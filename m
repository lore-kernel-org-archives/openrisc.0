Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144944;
	b=XVaCgb5J3sK2zDkkKenXg1S6rGmPHvo2rfTMH3eP4IVMp3EbPmHkok4GCcjkl8UrtBIx
	 vfBurWr5CVzd6WTnCUyJpwDQYk14BJNKMpqyd1A4ZnzJFwTs1+UmEQDY9AF5VUOb8xbf6
	 xjEhAHH7VnktLW01msa0n3bU5A447jGxTi8/5iW+Bg8de5UEWhxBg6OTOwHrufKoFBOCk
	 Dh3FSCEXpzWguOwPSne0jz69XphEo9guvll/s0nOgVIVpMuxyk0lAZDnIaJUMt1AvKxS+
	 +Z1slIerhpCT1CZ3zB1D+tjEQVB7nklchrRDBiSUhSxp9k7GnZScMSpfYnESbZymNqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144944;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=NVu+WJswwHFMQ6+1XR3rGo1PgQT2QhprI4uArj2uxzM=;
	b=xHkzGOMQR8TX0hxlY5Tq7V0h9VKQT+D12WH7qbV49Z0keOLmG9Gl/DWcEGq1CId4o5lg
	 XuXXr2YIj8sI14LVw/eNFuvKdxVn+mRaBo2/IIqwwQ3E8rkF0YbQJSbBoNQZc2ZLWSdpx
	 E30j1cGM1ijEgylKD/Z9/HLLWaOay0y56iSCGpHLUJz0uU2ey6zAyTFiRVC3QhaSWsIUw
	 apTLxOWSHC8H8aGepq1+y7Eu6uRhlkJPv6h6/USgPHEy4aB5s6nZWfElq5mzWP73nUWDQ
	 B2nTZABow4YJ3uW7w2zOzta/SfshqfCQvSxyArcqEj1wCJqffeSmm0+siEZf9mSQm/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=TKUOEgMe;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C959A606A692;
	Tue,  1 Dec 2026 17:09:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C959A606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=TKUOEgMe
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 914A21BCA;
	Tue,  1 Dec 2026 09:09:00 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 137963F7D8;
	Tue,  1 Dec 2026 09:08:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796144943; bh=UonsUyHHY7j+8g5NxSBkP+8/Mnkkgl6e1InbEhRzgm0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=TKUOEgMejhfyp/lsDw2RM4nVT1pqIrVHT2Th6n7RnCSn5wk/sVYpg7MQktRtWS9we
	 A0xUiC05mqGRm3niQRkgbvOE4ru0WmPStYYgiZxO6HW2qDhZbSQd5iF/7xStZtFF6v
	 DAZH1fKlkyKI+xofqC5uD3JygMqNHPZUUBRKkvWM=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Tue, 01 Dec 2026 17:07:17 +0000
Subject: [PATCH v4 15/20] openrisc: mm: drop __pmd_offset()
X-Mailing-List: linux-openrisc@vger.kernel.org
List-Id: <linux-openrisc.vger.kernel.org>
List-Post: <mailto:linux-openrisc@vger.kernel.org>
List-Help: <mailto:linux-openrisc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-openrisc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-openrisc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-openrisc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-dummy_ptxp3-v4-15-9dec1da6a49a@arm.com>
References: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com>
In-Reply-To: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com>
To: Russell King <linux@armlinux.org.uk>, 
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Arnd Bergmann <arnd@arndb.de>, Andrew Morton <akpm@linux-foundation.org>, 
 Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Barry Song <baohua@kernel.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Tianrui Zhao <zhaotianrui@loongson.cn>, 
 Bibo Mao <maobibo@loongson.cn>, Anup Patel <anup@brainfault.org>, 
 Atish Patra <atish.patra@linux.dev>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Dave Hansen <dave.hansen@linux.intel.com>, 
 Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
 Borislav Petkov <bp@alien8.de>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Jonas Bonn <jonas@southpole.se>, 
 Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>, 
 Stafford Horne <shorne@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 loongarch@lists.linux.dev, linux-mips@vger.kernel.org, 
 linux-arch@vger.kernel.org, linux-mm@kvack.org, kvm@vger.kernel.org, 
 kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
 linux-openrisc@vger.kernel.org, Muhammad Usama Anjum <usama.anjum@arm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1026; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=SoGufEoUfWpHm7STbWU0raxpcvUQp4m2f14PoiVtw1Y=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDv7BHf5rFPjBJEprL5PNwuBQNJW6IrFAnA6cI
 VZYSJ5y8+qJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw7+wQAKCRBt1cPRWsUx
 M3y2C/0dPDd0sqv5qXafNXkXOlENHRMWf1r9hgjwfnz0Z9Z54rrxMVkuoFlKvw2BS/VtQ8Xm4qU
 FDc3DWU7WPzpPtSfzXuGwkNTL8KUsfGvz1DAjlrEDeA31hrqEA77rBnJVXjYOYrgt1mfDYgQQCI
 AFSDspTgnlXotrH8KDgLLvnqk3/jI98DZq2rPFwIOSf36Al7lki0ZIB7uc16B5gC3SyduydrPuu
 yuDFw4sAsrv+CooyCHN2D6u+x11ee5LOqaM8JhnDWJid0/ZHy2lTV8XfglBdA08vKgrf79i8JVC
 nSI9D0zIFWKDbkByGqsu0waA9e01ZyoznqI6AKAxPmT/+D1Jh7Jz8Zs0YdhqsH0agbhN+E0IZS8
 OzSEUBkqutEWM6nDnmAu+bcEuypGIvXyg6YN6GvSAZHKgcpl5osa5A3Ih0JAlzXdpDSwoTQUoH0
 BP5HI7HjGmkCkW4cuhzZ8iFsEpo709oVuI+aG7aVt2UeQaRfc8UUZuGAsPGaMv6WeceVc=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133

From: "David Hildenbrand (Arm)" <david@kernel.org>

The macro is unused, and will collide with a folded page table helper.
Let's just remove it.

Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
Tested-by: Muhammad Usama Anjum <usama.anjum@arm.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 arch/openrisc/include/asm/pgtable.h | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/arch/openrisc/include/asm/pgtable.h b/arch/openrisc/include/asm/pgtable.h
index 13afcc0bd8631..7fceed641610c 100644
--- a/arch/openrisc/include/asm/pgtable.h
+++ b/arch/openrisc/include/asm/pgtable.h
@@ -331,9 +331,6 @@ static inline unsigned long pmd_page_vaddr(pmd_t pmd)
 	return ((unsigned long) __va(pmd_val(pmd) & PAGE_MASK));
 }
 
-#define __pmd_offset(address) \
-	(((address) >> PMD_SHIFT) & (PTRS_PER_PMD-1))
-
 #define PFN_PTE_SHIFT		PAGE_SHIFT
 #define pte_pfn(x)		((unsigned long)(((x).pte)) >> PAGE_SHIFT)
 #define pfn_pte(pfn, prot)  __pte((((pfn) << PAGE_SHIFT)) | pgprot_val(prot))

-- 
2.43.0

