Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059185;
	b=jdNSNTRDyJ9A0syuArUnvGm+BF+2v8sGutgKbDSi1mmyWwBZwxxHhUcYjpmvpt/HOv+M
	 PSi0pVMt7Rmi/1shxdCrWekQXrUbwUGgK7Ym5QCNcI4OGEpfctO73WzZdFjxJo6cWW2bq
	 UcXV6fvwS0eLLsIANN2wgj2U2xvAWGNdCsXTcZ+LD8Tlc5oUd8xD5pPhuqcHqRMf5MDSo
	 cr/KBK6y/LmOMa9wSOAUzFji+6qSL1U3Qg3qR4iTPkByPSmYeKVCVHD1ceJRxbx/BCIuG
	 IoUKNwkjXM0kl62UqYGD37GUtpUi84mumhiYKvVupy/UzN/AfTZ6xXRBVuLyRE/cRGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059185;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=Kp/z3MU7YGBqtXkYJdrZFPtXjtQiMfjPy6zAGRI75f8=;
	b=4GBAIv/ik9XcSyUGwykAGCXPwNV6cu67VUf4PK39ZY28NqzSOXJfeql8CQaadLXF2wu2
	 c79AJTEIpMnnZNYfjmIFhHjVCAoux3+wSEGQ00MhS7frkrruSdTr5EoZmXCP8gigyLy2L
	 2KiIELpk5fEGPotv5HdbvqXXfWrCQPNgt6/gkov6HW3XmrG5gK2KOLP//6v6R0aTurM7/
	 W8UoxRwRklow5KJla9gjcGvnAEtkDmrVzoTxf+1CLep38qF3QUaKu3bzfQoE6sZ0sZkU/
	 YQMxdVOmDngvNjCn5aJIiwRrQx+z8mIUHc8WXoblrIQqECbD08wn247+Jccz1KApTxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=AhbE9mUY;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3C60A606A320
	for <linux-openrisc@vger.kernel.org>; Mon, 30 Nov 2026 17:19:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C60A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=AhbE9mUY
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C33BA1595;
	Mon, 30 Nov 2026 09:19:41 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 4799A3F86F;
	Mon, 30 Nov 2026 09:19:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796059184; bh=vEzrqCWaH6sVkcTMp6OI/QOpWZT9yXWBiNbXxiv6lmA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=AhbE9mUYvXO1zBNmWDYn71ng1vhE5NpWemPvTvERcAFwZSfASc0tOoPoJvnVmVnR2
	 JFQ1mPXwKCm0NZVx1Y0RJBJLHlfSXqUO4mh2pT3dMoOd3QJf2FMRcIOc/0qIw7yCS4
	 8DRoMzRZCmNiO6+Sit2fzdSUKG2uJuKh3JRuf3RU=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Mon, 30 Nov 2026 17:18:35 +0000
Subject: [PATCH v3 02/20] ARM: mm: make nommu pgd_t a scalar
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
Message-Id: <20261130-dummy_ptxp3-v3-2-456081a8ed0e@arm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1081; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=ODmKgHrv0SlU2okc3grPddikJ1BO4DLAINSWVDYQruI=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDa/2xjm5MAIK2dj+1Xjwv6T6EIkmyNlwzeThr
 NRX0gWWoNWJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw2v9gAKCRBt1cPRWsUx
 M+5JC/9/Xu5K+xhLi7eAWh9ftOjmLBQKb9NCZKHRLQCOLHB2F0OfQAdfg04XsxGaXiRc3/T2Dqy
 Kersf/gV/wWRNYUq9eqY+stCRfSpF9/vY23891WibaZDdi0W0trMXrmbPSxkLoUShHxCRvMTmLo
 rx+dY/6jDzk0mMs3sJHoilALgaWMQOMHU/18SAreM2OuHjnAI1usPccwSyhiwb4XsXISexPWXMy
 tXhaL3DmUAUTKbZFmIGqaYSm60HJMGcoXYqFJ8bO5Y7Fe/5dVLgBVYwQTtOR43bnR0Wt4FfqQWb
 O0/+VSjNP4ytKRIPsWVTw4s15vDTxny2dtklh+oG/nM2BjTknjZM+3rxV5iwh/8H+VtHkwHZ8xn
 N4PeMRKDAk5lm0BJF8YBM1TDMwmDtDjb5Kpnsj5oO2y21RkIYZltGCxwYSInUASlQBK+aYad0Ol
 XQYy2yTK2u/gpi24QE48FHlNaO+D5JZ6dFuZF7csIHjmdm1x+reu4w7NXu9eeMQwZBq1o=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133

From: "David Hildenbrand (Arm)" <david@kernel.org>

As pgd_t is returned  from a function, like pgdp_get(). pgd_t shouldn't be
an array.

There is no need to match the actual arm page tables, because with nommu
there are no page tables. It's all just in place to make the compiler
happy. Making it a scalar will make the compiler happy.

So let's just use an u32.

Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 arch/arm/include/asm/page-nommu.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/include/asm/page-nommu.h b/arch/arm/include/asm/page-nommu.h
index e74415c959bea..88659b38e2364 100644
--- a/arch/arm/include/asm/page-nommu.h
+++ b/arch/arm/include/asm/page-nommu.h
@@ -18,12 +18,12 @@
  */
 typedef unsigned long pte_t;
 typedef unsigned long pmd_t;
-typedef unsigned long pgd_t[2];
+typedef unsigned long pgd_t;
 typedef unsigned long pgprot_t;
 
 #define pte_val(x)      (x)
 #define pmd_val(x)      (x)
-#define pgd_val(x)	((x)[0])
+#define pgd_val(x)      (x)
 #define pgprot_val(x)   (x)
 
 #define __pte(x)        (x)

-- 
2.43.0

