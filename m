Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597161;
	b=5gcU2iT6bKGf6VwjT8P/CBTWac4+61hHXA2SDAwSGsuhH1n92OaZhEmEljzZv4PatHnw
	 CpkWi1r4mUL5m+UUa1gv2phEc/xkQgaWqvRt+oT22seWu5MRVW2ddJ35L1KfKjE+8SHN8
	 FjX+tX133QANMc+KwxD0lqBUSQu2TL2FlQ/9Xw+Eoa8t+ayjzsZnfkEaRsTyGlXLtOmAN
	 uiOW0M8j9fgxAVKOtH0OCuVSmKafs7vaaE/0mP+9Om7+egBtljZKR+VpUeNzj+IXg4Xn8
	 r4w0bRwEtRprkSeIdJH1XLcf6/z6PA7yY6fv8EUPhjohUOgS0pAuSjz7jpZIT/kRVuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Wk54cIBsLoSRxXb8MUXEO+5ynTqMb4DqQVOyWC9Y70U=;
	b=FifuHAfPAgECXuZImBAEu9IYkez23xODdu6f/IQLaZi3fE6d65CbSlsX8LJENTPtXM7/
	 ydw5Z0HMyHAsev3G0pniyf3z/eRZszRnV99wx00TjhO+z52bdDCekOj3GwSDpgEq+4l0U
	 mP9USd9AKTdK+0dSjxZiqrE5+tUWhZHhk6XZlgofD3NfIOCY/lmPhkgUl+JIBYYDCfqN8
	 ovqNfzHD2mnaGP9ambMWxcp6jPwRPyP98ivVBX7NqXsDVOIhQAkfF3fb53eW6At4aXR3F
	 DR/aokQvgidrae0UQE8D5KRq2kZAcNTrRQ7R3P8No9uIJ/zp9rQI5n27jfBE/U0QylA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GXlklfwF;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F250606A31F
	for <linux-openrisc@vger.kernel.org>; Sun,  6 Dec 2026 22:46:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F250606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GXlklfwF
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-387006852f6so97154eec.0
        for <linux-openrisc@vger.kernel.org>; Sun, 06 Dec 2026 14:46:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796597160; x=1797201960; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wk54cIBsLoSRxXb8MUXEO+5ynTqMb4DqQVOyWC9Y70U=;
        b=GXlklfwFzeam9JWY21TwDqQV5+fXwwWgtNyxtPtakuIQ/5yqaQZsHax/P+KL/aIM+H
         exdSJe1QdOt5fhZcDgT/bckT2qWm5bRs4zW0Hi++3KHaTTZ3tuWnXRYQQyGJvy/UZhSd
         t6kCzQv02gLinlkPECXRmIdJq0N7d2o1sobh09zOogSsJxuQC2j6dCk+Q+s50DXVvvlv
         24ZQ2Kys9kOa08ykGF85vhBQDcgGzSn90i5HqB5arBobgns3FYs56DWSXAhVmKioI19A
         sRvYAKD6kFbg+v+2xvUoqGzX0SRRksWO8fSJkfi+T5X0iG4nmHlwGHQvh9jJyCAnxGkg
         RAAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796597160; x=1797201960;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wk54cIBsLoSRxXb8MUXEO+5ynTqMb4DqQVOyWC9Y70U=;
        b=qciPMipULImMY3STX4+8411gDAl3IEgWOmdO5Hqpmi2KuA1XRg/VvKf0lqIVVsurLY
         oIt3Xr8J6+yPQdCNfuEeyG58Bel9plwJbVNC/Bvpcmi67oC2pSBloFlBMYcT/VFf0OyT
         pA1lJqJT//yjzC7KPXfNHgxEKYztrbha591P2r+2z8mk61hhCWJR2afvKujZlU1Jy/j+
         HFGPyjL4VVmJVFk22DpTvfJoZLW/fEnJ8HxYlBxZRoDS/JRi9AKFXjwnNPR+Xk+f+ORb
         5GzxezMyV0sGfygHOUm/KatGVktDLJTR84JXLBMENtsdp7njuqRIEsGMSIdKlfQAJRPV
         baIw==
X-Forwarded-Encrypted: i=1; AL+hErGXyR4txFJ5ZZAiyK3GEwxcLDdFYf6lhQkDFi/LcQ65njivnqEHtmPLxcPBmR/5ML323VS0TR9KR3C/+L9YKA==@vger.kernel.org
X-Gm-Message-State: AB4q+uF9lgQz1RSr3hYgHwU6RpaUpmZvA6QdHSM/QsFuxyJ2JBSYmP3t
	FyRQqiYK2NgnJnfT6v09NNBc0r20mOCPZKpqjOu93shF8JVJcPqrdzh0
X-Gm-Gg: AZFdTZcjV4ynsyKl4Q9u5VpXP55N/0GjM34oCIkiM8R7oxBvhnJz9hrk1zzhk7mD+0k
	kPNw0/7T85gw9yQHhVuKTTa0exaTfYulGC4MdI01DP2Xl8cwnVW0Jfyc9CY9IDoTPW/scS7SMHC
	LpTkpj5Ik6tWN6BLXR1dy1wFTofTbNKadpIXX5dFHKMlUoPdBt2vUq6vLvrxURPA2LrUzQmSW1A
	xMGlEUCxd8DocH9WbMvbwzpIELVAR8VMHEcXijNyOK72w4anPGrKcx5bT6QbueqU0eUmjY8tkBU
	2QjfukaY5gpDm8dlZM6AyH7h1iOD1/514BA1BGNP+xfij6UZfisad7T9OcuTKXyIo/y0/KjL4st
	rH6BoyIJzRQmp2nSjBUTvG7TK6SbWYbGYMJ+DioFG6eebqrVIDybhNV3vUi1D/kVaVRqMOmZFLl
	QgdjE6KapK1E3/Cwnk67u3OaqMvdczNCkBEkTenTSOfRMbv5+/A4StwKv+f+f69P7xSUbvNmYKv
	IhIyIRrDeDeVjHgWff7AucHglNpBnY0THa7H/K2+Um9l8drDObjCkhrxG8CzGNZHhVQXqEqBH7c
	MXVgBNeuADrmJ3kctaSSyBSTwRFuoJTtq3CDa8DS+ctuk1++qwcRlcmO9utbQK89Kyzhw6+sKEY
	REGlIxdPAA9DBVdmQo0Q+SYykOyt/Zqv9tfn9UbfIl3DQIN/VSJd+l0Am0yUv476FDiQoHUjq/V
	1TdzFT93xeDMoxc76Blfw=
X-Received: by 2002:a05:7301:b05:b0:36a:79cd:12df with SMTP id 5a478bee46e88-387520f03fcmr7907849eec.9.1796597160074;
        Sun, 06 Dec 2026 14:46:00 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm40887721eec.21.2026.12.06.14.45.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:45:59 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: Mark Rutland <mark.rutland@arm.com>,
	Gary Guo <gary@garyguo.net>,
	Sasha Levin <sashal@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Stafford Horne <shorne@gmail.com>,
	Boqun Feng <boqun@kernel.org>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Lyude Paul <lyude.paul@maintainer.cc>,
	linux-openrisc@vger.kernel.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Will Deacon <will@kernel.org>,
	Jonas Bonn <jonas@southpole.se>,
	Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>
Subject: [PATCH] openrisc: replace GPLv2 license headers with SPDX-License-Identifier
Date: Sun,  6 Dec 2026 14:44:53 -0800
Message-ID: <20261206224512.380384-1-enelsonmoore@gmail.com>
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

Several files in arch/openrisc contain GPLv2 boilerplate text in their
header comments. Replace this text with SPDX-License-Identifier
comments. Also take the opportunity to remove the file name from the
header of one file, which is bad form.

These changes were largely scripted.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 arch/openrisc/include/asm/atomic.h        | 5 +----
 arch/openrisc/include/asm/bitops/atomic.h | 5 +----
 arch/openrisc/include/asm/cmpxchg.h       | 5 +----
 arch/openrisc/include/asm/smp.h           | 5 +----
 arch/openrisc/include/asm/unwinder.h      | 7 +------
 arch/openrisc/kernel/smp.c                | 5 +----
 arch/openrisc/kernel/stacktrace.c         | 5 +----
 arch/openrisc/kernel/unwinder.c           | 7 +------
 8 files changed, 8 insertions(+), 36 deletions(-)

diff --git a/arch/openrisc/include/asm/atomic.h b/arch/openrisc/include/asm/atomic.h
index 8ce67ec7c9a3..7ad32884718b 100644
--- a/arch/openrisc/include/asm/atomic.h
+++ b/arch/openrisc/include/asm/atomic.h
@@ -1,9 +1,6 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /*
  * Copyright (C) 2014 Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2.  This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
  */
 
 #ifndef __ASM_OPENRISC_ATOMIC_H
diff --git a/arch/openrisc/include/asm/bitops/atomic.h b/arch/openrisc/include/asm/bitops/atomic.h
index 35fb85f61b4a..f51ccf90c50c 100644
--- a/arch/openrisc/include/asm/bitops/atomic.h
+++ b/arch/openrisc/include/asm/bitops/atomic.h
@@ -1,9 +1,6 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /*
  * Copyright (C) 2014 Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2.  This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
  */
 
 #ifndef __ASM_OPENRISC_BITOPS_ATOMIC_H
diff --git a/arch/openrisc/include/asm/cmpxchg.h b/arch/openrisc/include/asm/cmpxchg.h
index fcf1bc8db8fe..416381b24f0d 100644
--- a/arch/openrisc/include/asm/cmpxchg.h
+++ b/arch/openrisc/include/asm/cmpxchg.h
@@ -1,13 +1,10 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /*
  * 1,2 and 4 byte cmpxchg and xchg implementations for OpenRISC.
  *
  * Copyright (C) 2014 Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>
  * Copyright (C) 2017 Stafford Horne <shorne@gmail.com>
  *
- * This file is licensed under the terms of the GNU General Public License
- * version 2.  This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
- *
  * Note:
  * The portable implementations of 1 and 2 byte xchg and cmpxchg using a 4
  * byte cmpxchg is sourced heavily from the sh and mips implementations.
diff --git a/arch/openrisc/include/asm/smp.h b/arch/openrisc/include/asm/smp.h
index 84653aaffa96..c7487eb34bba 100644
--- a/arch/openrisc/include/asm/smp.h
+++ b/arch/openrisc/include/asm/smp.h
@@ -1,9 +1,6 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /*
  * Copyright (C) 2014 Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2.  This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
  */
 
 #ifndef __ASM_OPENRISC_SMP_H
diff --git a/arch/openrisc/include/asm/unwinder.h b/arch/openrisc/include/asm/unwinder.h
index 165ec6f02ab8..e471c28b0b1a 100644
--- a/arch/openrisc/include/asm/unwinder.h
+++ b/arch/openrisc/include/asm/unwinder.h
@@ -1,13 +1,8 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /*
- * OpenRISC unwinder.h
- *
  * Architecture API for unwinding stacks.
  *
  * Copyright (C) 2017 Stafford Horne <shorne@gmail.com>
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2.  This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
  */
 
 #ifndef __ASM_OPENRISC_UNWINDER_H
diff --git a/arch/openrisc/kernel/smp.c b/arch/openrisc/kernel/smp.c
index 65599252f3d4..dc4b62663e0c 100644
--- a/arch/openrisc/kernel/smp.c
+++ b/arch/openrisc/kernel/smp.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Copyright (C) 2014 Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>
  * Copyright (C) 2017 Stafford Horne <shorne@gmail.com>
@@ -5,10 +6,6 @@
  * Based on arm64 and arc implementations
  * Copyright (C) 2013 ARM Ltd.
  * Copyright (C) 2004, 2007-2010, 2011-2012 Synopsys, Inc. (www.synopsys.com)
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2.  This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
  */
 
 #include <linux/smp.h>
diff --git a/arch/openrisc/kernel/stacktrace.c b/arch/openrisc/kernel/stacktrace.c
index 54d38809e22c..3041d3b803f9 100644
--- a/arch/openrisc/kernel/stacktrace.c
+++ b/arch/openrisc/kernel/stacktrace.c
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Stack trace utility for OpenRISC
  *
  * Copyright (C) 2017 Stafford Horne <shorne@gmail.com>
  *
- * This file is licensed under the terms of the GNU General Public License
- * version 2.  This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
- *
  * Losely based on work from sh and powerpc.
  */
 
diff --git a/arch/openrisc/kernel/unwinder.c b/arch/openrisc/kernel/unwinder.c
index c6ad6f867a6a..0c519c7ef52e 100644
--- a/arch/openrisc/kernel/unwinder.c
+++ b/arch/openrisc/kernel/unwinder.c
@@ -1,13 +1,8 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
- * OpenRISC unwinder.c
- *
  * Reusable arch specific api for unwinding stacks.
  *
  * Copyright (C) 2017 Stafford Horne <shorne@gmail.com>
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2.  This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
  */
 
 #include <linux/sched/task_stack.h>
-- 
2.43.0

