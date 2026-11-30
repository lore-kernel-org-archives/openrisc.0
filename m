Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059219;
	b=ziCjkbHELiFDXx8KOyDwGnl3dCArR5nC17GBV9j3+Rb6watUQoTIWBGim9Hu6BZtzyYq
	 wWOGZr8FT0tJPKrXhQp55qUPVSPjt9wtiVcQStUuu6JsKRH9+Wpxv0YRuuESB+6BpQObc
	 hSDCxRnLbciORPlvX6mvtKb7J1UgqfstHYIO40Yg1fOojciLqSf/9+tmLwFS8tRZnAfIG
	 pc4aSEObMyYs+RfpApvuZFxci7nKsFfZF3DCHj9q2Pu7Gt/82Snd1nhTaIraOGQiHqVAB
	 WswzY1r70M7S7VSKndXauz1R7EqbmoBmcL0RHPV0+A7CJmBtz3baTko/ZATNoR/jRRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059219;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=JqJcyBohCCmTzbrZNGYTNNTZHJuSiPVln17AJPhHdQk=;
	b=qT/F1KqahOQzB2bzmjNUOuogygQkh6CqdQC+dFkFPa9N5kIBemB9aa8bNXsWH0FAZhO3
	 r4BdOT+ntmQm9R97HtwbZx1H4NOectGH21N/ZAjKHb/6QEDWnFkbxlJ3QXUPVsGEtKaJf
	 kQ6cO3hHvLeGHjEo8bkvfOny5nKDaVNoLy1Phgskwk4k7/Pbbjc7aKc+BIwyOQQ5IUmdr
	 W7U1sAk1tgR8X1RIN8VIhSgTUdI80HpEl+lYdoLBlQRctpC6Aioj0y47pdGNoN9jQrHyG
	 WRQbpHzBgT14frK3IAkVPHCTMabC4YDeQqi+zVhq8hkaREIgzhSKWE4PemCjHNatVuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=SO7RFm4l;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BF4FA606A681
	for <linux-openrisc@vger.kernel.org>; Mon, 30 Nov 2026 17:20:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF4FA606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=SO7RFm4l
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 672561595;
	Mon, 30 Nov 2026 09:20:15 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 21E613F86F;
	Mon, 30 Nov 2026 09:20:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796059217; bh=t0SkgFkvYDykWTdwPClx+wiQRsFxgewU3m4qBQArb9Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=SO7RFm4loR8o6XSGohLltwgblNR3XXXZvGTX9ki4h4khZHK/ddQfNpVItxzdwPhg4
	 k8q8eNsrDTulcauXlTU88e/j/z2H8ItwTpQKU5MMymC+c1cnQbnf5s3wbFGSZiFLGF
	 60VzkhAyWNEJVG48XrSnNP1ltOpvSEPBjZQydV40=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Mon, 30 Nov 2026 17:18:39 +0000
Subject: [PATCH v3 06/20] MIPS: mm: define pud_leaf() only when PUD exists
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
Message-Id: <20261130-dummy_ptxp3-v3-6-456081a8ed0e@arm.com>
References: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
In-Reply-To: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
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
 linux-openrisc@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=952; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=yLp6pLFkEq1XlBsrO8HJPn9OYitILCqfI5l0JaR3PzY=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDa/4LqXUc8/O0ehsC0qWe39ezReW1tBnrIIn5
 c4pKI0APFqJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw2v+AAKCRBt1cPRWsUx
 M+ukC/wLqGS83M/8WbqjyCyRpWk8JnO9XSn01JPRz183Crxx39B55/2D4W5E8RumJdhc5oXkE5b
 h6nPJ8yjX2RyvdGTWYDQG4LNfL/yh6L06jt9qo/WVd5SNwHoxIH8rHUx6Cxdxwzy1t2WkmZXalI
 VqroIWuA8A+SQbwAD89lK0sAZTEOFIPjmchDePOg2nlzO59RmB377xMta7jjzR2U9No6wTC7C/2
 DDZ8us3+Y6iEbqwTN5wqnTiB83VSS+O0uZb/aLIFXKrInXWeIZdywHnfTGdbulem/WHMDSeOhtD
 msSxzJFf5AZ6sVNkiLoSXMhSuGmQNLwkQ+gwdm3Yoh31Hp5uEFoqx576INYz7VrYxnQteB7+lKO
 h/PKRbKsggsON2CDvAj1WDEZXnQkZN+MDhUyMx3PPlPgVXfzuf8oeLLiKpMaJX8PkrbbhJgIwup
 AE+rJHdJLjhRgvRByLOXbGQddEowRb+0wYlc6BmNaQ4emGBO0bpxqE6dqCDW3/tXyBKvI=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133

From: "David Hildenbrand (Arm)" <david@kernel.org>

In include/asm-generic/pgtable-nopmd.h, pud_leaf() has hardcoded
to return false as inline function, but it misses the "define pud_leaf"
part.

To prepare for fixing that, define pud_leaf() only when
__PAGETABLE_PMD_FOLDED isn't defined.

Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 arch/mips/include/asm/pgtable.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/mips/include/asm/pgtable.h b/arch/mips/include/asm/pgtable.h
index fa7b935f947ca..151f4d15bd12b 100644
--- a/arch/mips/include/asm/pgtable.h
+++ b/arch/mips/include/asm/pgtable.h
@@ -745,8 +745,10 @@ static inline pmd_t pmdp_huge_get_and_clear(struct mm_struct *mm,
 
 #ifdef _PAGE_HUGE
 #define pmd_leaf(pmd)	((pmd_val(pmd) & _PAGE_HUGE) != 0)
+#ifndef __PAGETABLE_PMD_FOLDED
 #define pud_leaf(pud)	((pud_val(pud) & _PAGE_HUGE) != 0)
 #endif
+#endif
 
 #define gup_fast_permitted(start, end)	(!cpu_has_dc_aliases)
 

-- 
2.43.0

