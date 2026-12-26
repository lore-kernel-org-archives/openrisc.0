Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798309524;
	b=jooU07MNTuo1cY9/YB4CgzFveNmOYinrew6k0yCaEoJhYEf1vVenabSXcFV2Pftse+Ih
	 I730ClIXBBdET0r7JXbhxupKLOlM2/f9V38boev+ZL5Scfi9eD4lESLJJXxoy9BY1d0uI
	 cWfCkxsxmoXf9/zO6rUny0hzuZHIyxdP+D81QYmpvdBCOHFe6hvXtoMRqAtIUZpXAhA8x
	 i9LYPVgAwI9OCMrteCD95wyHi4pLLmy67JE+t8/Z8dv0uTlN5fUrqCm4VQqnYMPUMg5B9
	 6sTZBWk54pe442BC1kzLbno8WgDBNME4vT8D7LBhlhurA3E7GMkPKFcE6CenNWeII3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798309524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nfZrPORdu/Cvi2NAboMfaHG6oR35+h/OXD2MBUSV548=;
	b=xPl++JpM2UvZ2l8vnaayBq0YL40j2etLOcW4Gvx9v76l9cLmz3Q+AS90CTjT2dFDgkfT
	 5Tv8B+eZZ+wgYA6qDfRdmdEd1a1+8mNK5MY4r7J1RLVdxzq7P4OuVc3YvLF+NJoNoW+fG
	 rwgKEUrAcEyEfSxOBTxxlImnscf41f8zChBFHda7GHI8swnJA0OP13kSPYCcudLfLVTQo
	 Ebwun3H1FnII/CTcsIFdOyAfEdii6uiQSre44M9OA+ZkeHpyRN8MP1i9wm4lMktGn+Lnt
	 YCozhn40AzN54a7Q1qcLsWa0Gbu3yzWRVmV9zfqGmScu6g7bzxhysNRBoOrQAakRdrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fTwp8Ji4;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E22F3606A31A
	for <linux-openrisc@vger.kernel.org>; Sat, 26 Dec 2026 18:25:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E22F3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fTwp8Ji4
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so30180015e9.2
        for <linux-openrisc@vger.kernel.org>; Sat, 26 Dec 2026 10:25:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798309522; x=1798914322; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nfZrPORdu/Cvi2NAboMfaHG6oR35+h/OXD2MBUSV548=;
        b=fTwp8Ji42gUmsD0lpb3DYXFOTD2BDncT+FX8JYdPWjUkt5Yo+2NkWS1NAiHJYIgFhS
         +6L1qT4FHMkG8RB6M2hj4/t4DRpknzNcA+kB0+szv00/ihfEVKRLLs0YMjGkksPZLCYt
         TgzIaGynWatMXcWuHUF4jJqDG5BDUGSjkbf+REmEYDijrKh3tNeCOJRy77UD8LTweq1t
         kd3AJabj6zZ3hR57b0bETbdGM2i5Up4Eq+T7G9Nx6IfT7nymLWjsks4KY3ns38bZBmyP
         MZ4Hj75W3016EwNn62ULQJe2rZUMys3zDilTaeCsNkXCZn1gseaBZaS6A7kaiDMnTG2s
         O/EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798309522; x=1798914322;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nfZrPORdu/Cvi2NAboMfaHG6oR35+h/OXD2MBUSV548=;
        b=Tmb8HZTrw5K0/vcJKuJie/Ko26tRa0VMMmIUD31m8V6yIlSy3Xg/Wvp7oA50smEVX8
         +L6UZ633YrJWhOl7tc290g5asi/DLj1gtBFG4FXvIDgdJ+gA6ygo2CZ46CwqNA3ns8wf
         9IwLvZ/LAC0bp+E1WtqGq2kga11Ffu7NWNiNRd3IThjwQuL+r4djxDOObKlJiH2H7tuX
         7t8i1blVO+h0AavMHYvy9AWiJmqbIRM3L9BThgUCEzkLcq0eHgLwD+98P4j5EA0ygd3x
         nfNCtdZaw7Wo5NlgI84w32gf6U6wFmPGq74fayqvYTBVU8ZBfx9L0K67HmcYMXvjovxz
         rZ6Q==
X-Forwarded-Encrypted: i=1; AL+hErHIAQDiMmXMPy7SZ5AXPA8BBLganMs9GI+lilfuFqIkpASt6Sa1LezXu7su5jqIVPyfiVW+br40h1cs+AGYkQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF33BK9qxRWlL4C0PkIcuIORd8scIxlu8zQEM/DXlzNWx+lPRGO
	HZnpKxBF44Dak8NKxJ3+5sdfkWsKNS8S32Gi9XUs1gml1gUEJv3bVIaX
X-Gm-Gg: AZFdTZe4tuvuAf0+SKqN1RkJldYQWIukUCHWyPNLUlVJZBXP4EbUjw31I61CP5X8na8
	vHfSxjanXViOKE1KocpRSWL9KVvP3HqlOX8S5sGb6LwHo0XB4V7ejxgp7TSeNnxbXRTeN5TQdjQ
	9INuczYMNLpYUFEUloefMgL1UhYr9DlAlAsEWHddwZugTsIup8ja0oU9A+xIr4D3uFTvoxTGZBz
	cEzN/pzCDc3DR8M8IybA6oguGmOM4VOUksjOn27ThQnmNJ7ixJT5gOp+dsoc5VK9VbyRYRdAaL0
	5EgGVFiZp8XJv8slvaONeF2NSHekidIzqck4EsFp6gD977X2AXF9hc3ErlUDhjf1uTt7J5ocqsx
	ADNj4hiMS52DCB25ytJwFWjfz18VHvH4iyAWtIAkM/REjqGtLhK4atpG7F4Tu+PiNmPu0c9Y4vp
	D9th85RsnMkp63zpD3hdnRm+Ku5MphLagK0FCoulquWP9g1hxqAEs78Wv3NR4uA8Gq/9wUnIMqo
	6Zb32mbgTSeje0vqbblkYXa6kDsubc0ovaznN9Pg/RY3KMEcLP9BOhUliVq56GkL5F7gmDS1zwz
	2XDrT1F6I7Yn/BOd57apSXwCXTtkLjeD+7Z/VAGD7gKId7/JJA==
X-Received: by 2002:a05:600c:8b17:b0:4bd:a1a5:d500 with SMTP id 5b1f17b1804b1-4bdcf8b02camr250861445e9.21.1798309522247;
        Sat, 26 Dec 2026 10:25:22 -0800 (PST)
Received: from TPE16G3.. ([37.142.158.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm570192595e9.4.2026.12.26.10.25.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 10:25:21 -0800 (PST)
From: Vladislav Perepelichnyi <9884070144v@gmail.com>
To: Stafford Horne <shorne@gmail.com>
Cc: Jonas Bonn <jonas@southpole.se>,
	Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>,
	Jonathan Corbet <corbet@lwn.net>,
	linux-openrisc@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladislav Perepelichnyi <9884070144v@gmail.com>
Subject: [PATCH] openrisc: Enable HAVE_IOREMAP_PROT
Date: Sat, 26 Dec 2026 20:25:15 +0200
Message-ID: <20261226182515.239162-1-9884070144v@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-openrisc@vger.kernel.org
List-Id: <linux-openrisc.vger.kernel.org>
List-Post: <mailto:linux-openrisc@vger.kernel.org>
List-Help: <mailto:linux-openrisc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-openrisc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-openrisc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-openrisc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When a process maps device MMIO into its address space, for example
through /dev/mem, that mapping cannot be accessed with ptrace() or
/proc/<pid>/mem on OpenRISC. The access fails with EIO, because
generic_access_phys() is only available with HAVE_IOREMAP_PROT.

Add pte_pgprot() and ioremap_prot(), and select HAVE_IOREMAP_PROT.

ioremap_prot() gets the protection bits of the user mapping. Reject
mappings that the kernel cannot read, such as PROT_NONE, and clear the
user access bits, so that user space cannot access the kernel mapping.

This depends on pgprot_noncached() for OpenRISC: without it, the user
MMIO mapping is cached, and the kernel MMIO mapping would be cached as
well.

Tested on the QEMU virt machine: reads and writes through
/proc/self/mem and reads through ptrace() of memory mapped from
/dev/mem failed before and work now.

Signed-off-by: Vladislav Perepelichnyi <9884070144v@gmail.com>
---
Depends on: https://lore.kernel.org/openrisc/20261225193711.278470-1-9884070144v@gmail.com/

 .../features/vm/ioremap_prot/arch-support.txt     |  2 +-
 arch/openrisc/Kconfig                             |  1 +
 arch/openrisc/include/asm/io.h                    |  1 +
 arch/openrisc/include/asm/pgtable.h               |  9 +++++++++
 arch/openrisc/mm/ioremap.c                        | 15 +++++++++++++++
 5 files changed, 27 insertions(+), 1 deletion(-)

diff --git a/Documentation/features/vm/ioremap_prot/arch-support.txt b/Documentation/features/vm/ioremap_prot/arch-support.txt
index c0a2d8f56046..a857fcfbb794 100644
--- a/Documentation/features/vm/ioremap_prot/arch-support.txt
+++ b/Documentation/features/vm/ioremap_prot/arch-support.txt
@@ -17,7 +17,7 @@
     |  microblaze: | TODO |
     |        mips: |  ok  |
     |       nios2: | TODO |
-    |    openrisc: | TODO |
+    |    openrisc: |  ok  |
     |      parisc: | TODO |
     |     powerpc: |  ok  |
     |       riscv: |  ok  |
diff --git a/arch/openrisc/Kconfig b/arch/openrisc/Kconfig
index 3a2fce6ffee3..30db9d11308a 100644
--- a/arch/openrisc/Kconfig
+++ b/arch/openrisc/Kconfig
@@ -37,6 +37,7 @@ config OPENRISC
 	select GENERIC_CPU_DEVICES
 	select HAVE_ARCH_JUMP_LABEL
 	select HAVE_ARCH_JUMP_LABEL_RELATIVE
+	select HAVE_IOREMAP_PROT
 	select HAVE_PCI
 	select HAVE_UID16
 	select HAVE_PAGE_SIZE_8KB
diff --git a/arch/openrisc/include/asm/io.h b/arch/openrisc/include/asm/io.h
index 5a6f0f16a5ce..ad26f83ed3fd 100644
--- a/arch/openrisc/include/asm/io.h
+++ b/arch/openrisc/include/asm/io.h
@@ -29,6 +29,7 @@
 #define PIO_OFFSET		0
 #define PIO_MASK		0
 
+#define ioremap_prot ioremap_prot
 /*
  * I/O memory mapping functions.
  */
diff --git a/arch/openrisc/include/asm/pgtable.h b/arch/openrisc/include/asm/pgtable.h
index e862310c3e57..e6b65aec94e9 100644
--- a/arch/openrisc/include/asm/pgtable.h
+++ b/arch/openrisc/include/asm/pgtable.h
@@ -346,6 +346,15 @@ static inline pgprot_t pgprot_noncached(pgprot_t _prot)
 
 #define pgprot_noncached pgprot_noncached
 
+static inline pgprot_t pte_pgprot(pte_t pte)
+{
+	unsigned long pfn = pte_pfn(pte);
+
+	return __pgprot(pte_val(pfn_pte(pfn, __pgprot(0))) ^ pte_val(pte));
+}
+
+#define pte_pgprot pte_pgprot
+
 extern pgd_t swapper_pg_dir[PTRS_PER_PGD]; /* defined in head.S */
 
 struct vm_area_struct;
diff --git a/arch/openrisc/mm/ioremap.c b/arch/openrisc/mm/ioremap.c
index 3b352f97fecb..12c97297bf75 100644
--- a/arch/openrisc/mm/ioremap.c
+++ b/arch/openrisc/mm/ioremap.c
@@ -43,3 +43,18 @@ pte_t __ref *pte_alloc_one_kernel(struct mm_struct *mm)
 
 	return pte;
 }
+
+void __iomem *ioremap_prot(phys_addr_t addr, size_t size, pgprot_t prot)
+{
+	unsigned long val = pgprot_val(prot);
+
+	/* Reject non-accessible mappings, such as PROT_NONE */
+	if (!(val & _PAGE_SRE))
+		return NULL;
+
+	/* Never expose kernel ioremap mappings to userspace */
+	val &= ~(_PAGE_URE | _PAGE_UWE);
+
+	return generic_ioremap_prot(addr, size, __pgprot(val));
+}
+EXPORT_SYMBOL(ioremap_prot);

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
prerequisite-patch-id: 3fe35f8d8bd0849bb2a3a0d1b2a1db0f12e9fd94
-- 
2.43.0

