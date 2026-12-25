Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798227477;
	b=NcOIAXCJR73a+0q7x1te9E9KrpWliqvCM0LuqL4EvHo8DQ+/Rk5XoKwm5ExplzWAt6bf
	 uN9VvvDTvNkIMKjmVeyIxc84OjmXrWEiheYTWAk0BA6W/Rjdf5S8gmjgoJh0bJGOlpcLz
	 +4q7FeUOgg7DeDyrxM1mwZxmxoDuhza02PIw8YeJrsoLsV5y871q1plEORwe6YYKJ3KiR
	 hHA8QyazifEF2Q8feh4DWy4wdPKatjNyeXnal1fNnHWBq/dhjGrCXtVXxc0F0yJbsqszC
	 ri+FPp/YuqX3sSE6MYd2OHnPiSU85N0wxOPuwheMdMkq6OnN3yxKS1nNtG164p64zAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798227477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=E+GGnAYzfXh2Au9Vo2tIsNWjGzqR+0icZN81fQymbno=;
	b=Ov2IwwbDZGPGADzZohknhtBXGwh/aIr9sxsMWoRPUb5qjc7DS0GW79TBB4Jyd9MgY8Vr
	 RPB9aSOS54GgNONFtk+Kp3BA3+kYSdBDGxeD8WNpkomcCxF4bYFA78q1HVp5Fc1wDssAz
	 KEoNt8MFHQsbeUhm3vUXCVPBtQkEiLHlT0dQasnZ91cBG4mA9Oy5E8Y/xqhGnHQzjbsbc
	 dlDj32Z8vbsK8wYL/5meTIK+L2I0QB++5Xb7TYNVI+/7UUNVYoZ2SYZd6VW7pM9nkoMR+
	 DHS71wjgMknBzmf7Dla9rYOM8oR4W6HPLf8B2F+o6KVII1rX3mMyuvGrQmEoOsq+qIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TVTZNuhe;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EEAF606A31A
	for <linux-openrisc@vger.kernel.org>; Fri, 25 Dec 2026 19:37:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EEAF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TVTZNuhe
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so21707755e9.3
        for <linux-openrisc@vger.kernel.org>; Fri, 25 Dec 2026 11:37:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798227475; x=1798832275; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=E+GGnAYzfXh2Au9Vo2tIsNWjGzqR+0icZN81fQymbno=;
        b=TVTZNuhe4lWBxBKhcScy6UVBeRVmblGGPQ/CXAgEa2w2EqRTrmnjXuPt8VZsYOG7tJ
         iVXn6vNiI7cyHoXZhOYQ9Caj4lOh+8jfo4PwcJlQYH4W/B/6qTpKJNju2IX27l/S0r3T
         26dNrsp+Cge6nEI0931+ZSC8Yz45l73fAisQ5Slu7vbysyKkaciUvCa2Tz+FqgcOvT9p
         GsN+Skmru1CFqTEZGKYFMIBcSgHrfBuP9vAP19tPVmMBvXBP5HXLdqztsLjzSoWzorYh
         HcJ5ILsUquQkAHMWDQNZrqbPT+zolO7Y6aerOCw3GQOnObyCAqHJ0I6ccIz9hjQg85GL
         ARGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798227475; x=1798832275;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E+GGnAYzfXh2Au9Vo2tIsNWjGzqR+0icZN81fQymbno=;
        b=DPG19BZSvC7cxp2ZtDJKeSKeMHM4+z3zKlfqedzmIwfwaxn0Gczgpq/2ssL+KL8Ot3
         Qq8KE7PvLBVH3vinGhi8XIBSYvIxaM918M5e5v0Y0SdRD6yYiElGn0Yt5W4s/H3Ku1SO
         Iol7NsPAOA6n0iMxn1kse48/TfGjcWz7nb+2bEWiSv+RT//nhcOIL84Pn/5Jq+rp+FLO
         +WgljyIgJ18/M2cim5xUVSCS3trvdP1L15IS5Cv0TfGZ17kp2dw6d99bmKdl5luAzxDp
         Uxl4zXloHf7HvUgMGQMDFRWUUd1QT4vDOmNQKVj+oQoxe49/XnflVslFqTzJcVuWtt+B
         Uisw==
X-Forwarded-Encrypted: i=1; AL+hErGur3eXrmmXZ+cG+RQ6GilO1rk8Pvg8tHXcNxzGixzs8r3sHRaDRctDftFIv5AL6Wq50DAoItTEEz8M0DQK3Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHUOSZbmypOFV6k7WhQRYBPIGRPGPpBgAZPpnq96spQRU3DKzKO
	zOsFIU5xsa/F8TP0tEmCf2YSXD5l7YZH0OH0+qIkRP7FzQG+oaADdi2k
X-Gm-Gg: AZFdTZdrBlH+6+LWz6r4jn2J+TpVGqOigtTo9x0B7cEdXSt1FnDHNv5OFi4c7XzYzpG
	V9ENWLswSvAovwXGnr2kKNUtiG81hngBKwFVaBHZMWuECLx6rjSczMSIqjZi4/RaGHXphFm2n+K
	8Bta5+dVRgENV584grmCqlA77vWpoavxeqUZWHM9j5xLpgst6Lw10kXHpray4fbpwUUQEQ3y5d/
	TUdA77wXFQxp6yCCI0PRGS95evAvHkYu54CNb2K6sp276q1c01IEPxRjHCtr83fteN1BFV8RnQc
	xSmX6Juz0ON6CoTYXzMCG8DtvcreGeJNBCBHYji0Ss/BL66smOKwu3rA5g+/GY2F+YpwUq5fINp
	sCAf3bZ0VV67FjbjagAFg1WAmFXWcBi9IZIBh3JA/xYaJdgOdI4kgoi+HLQkptMPF3s6V0BsS00
	PEVR8aJSoQAft4nlHPYiTHGHu3In8W0BXmVOp1waZHvO/yUzVAIbrZzQIHG+8k62SvxeNuw9zhF
	9SbYtcfRd5IJ2rXGuWcNimRz2PFHoFWmgYfzrQxL8F0qW6j1uoDNdO1fDP22dKZRw/PsiTgpjHR
	2/npTCAdus9DVY8d50rG1Z/WhX/aiTdcMu3sE0IcAVve5gG50Q==
X-Received: by 2002:a05:600c:c16e:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bdcf8e49f4mr206268505e9.31.1798227475628;
        Fri, 25 Dec 2026 11:37:55 -0800 (PST)
Received: from TPE16G3.. ([37.142.146.205])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm507428275e9.14.2026.12.25.11.37.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:37:55 -0800 (PST)
From: Vladislav Perepelichnyi <9884070144v@gmail.com>
To: Stafford Horne <shorne@gmail.com>
Cc: Jonas Bonn <jonas@southpole.se>,
	Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>,
	linux-openrisc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladislav Perepelichnyi <9884070144v@gmail.com>
Subject: [PATCH] openrisc: Add pgprot_noncached()
Date: Fri, 25 Dec 2026 21:37:11 +0200
Message-ID: <20261225193711.278470-1-9884070144v@gmail.com>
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

Currently, when a user-space process maps physical MMIO memory into
its virtual address space (for example, via mmap() on /dev/mem),
the device page ends up being cached because OpenRISC does not define
pgprot_noncached() in asm/pgtable.h and falls back to the no-op in
include/linux/pgtable.h. This bug was reproduced on a Sipeed Tang
Mega 138K Pro FPGA board using LiteX and a mor1kx processor, with
the issue confirmed through timing measurements.

Define pgprot_noncached() in arch/openrisc/include/asm/pgtable.h to
set _PAGE_CI (disable caching) and clear _PAGE_WBC (write-back cache)
and _PAGE_WOM (weakly ordered memory). The fix was verified on the
same board and confirmed to work correctly.

Fixes: 61e85e367535 ("OpenRISC: Memory management")
Signed-off-by: Vladislav Perepelichnyi <9884070144v@gmail.com>
---
 arch/openrisc/include/asm/pgtable.h | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/openrisc/include/asm/pgtable.h b/arch/openrisc/include/asm/pgtable.h
index 7fceed641610..e862310c3e57 100644
--- a/arch/openrisc/include/asm/pgtable.h
+++ b/arch/openrisc/include/asm/pgtable.h
@@ -335,6 +335,17 @@ static inline unsigned long pmd_page_vaddr(pmd_t pmd)
 #define pte_pfn(x)		((unsigned long)(((x).pte)) >> PAGE_SHIFT)
 #define pfn_pte(pfn, prot)  __pte((((pfn) << PAGE_SHIFT)) | pgprot_val(prot))
 
+static inline pgprot_t pgprot_noncached(pgprot_t _prot)
+{
+	unsigned long prot = pgprot_val(_prot);
+
+	prot = (prot & ~(_PAGE_WBC | _PAGE_WOM)) | _PAGE_CI;
+
+	return __pgprot(prot);
+}
+
+#define pgprot_noncached pgprot_noncached
+
 extern pgd_t swapper_pg_dir[PTRS_PER_PGD]; /* defined in head.S */
 
 struct vm_area_struct;

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.43.0

