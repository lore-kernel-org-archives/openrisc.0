Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796594323;
	b=5qyoqKL/zg186x+uIiF23zr5VjLkG2VxBXPo9Tr+Y1HWdQXf/NcS4ci+UmTnMhRL6/c5
	 MC+Xyo7uAY3HF8wUoWp1v9nTkI8dtcwaPZGczzN8faFHDfY2d7zNxB5KjaE6PJKRHDIKT
	 Z9YMw1f9stJpp4ic7EfA/r3bE1MJkc2T4Gw2FU/WpfreHH06aaOCdJdfG6ELtgXAtuJn2
	 UA+ZlIWH8LmnFLmMZdDMDumhXZ7ityNqh42EMG7hpQeMTgMKRLBtGzU9pE9APHRJKTfIG
	 IdpTjSVsrmlucEJz+Ou6EbpwdldLHwNf5YOrqXmOkDnlunRpBZkhB3CiJh6bgAEBOqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796594323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BzJFygjiU6puyyT2mw8NcO/5khX3CYR2qdWJ0sH/sy0=;
	b=BC4SLS04vQAkfKxs2RNxcVnEEJNZ+MOG3eNXbdfVubT4tOt4iNm+NidFYTLCKiIoS5mT
	 WVW576uXZr47kErReaKFBZOV0h1dGfyNVocpmvdEbCtHj3tJYcvCsKJadh+0ONd8dci3E
	 vhlOAFEBNQyAeyrgP5McVUPXUumziEveGDUmdW57i5a50TvRcOwaE1nBz/5mBt5Rbkx4U
	 drv+Iil8eBO75NMWtWiY+ZY6KxamhGqMN2Gm3HtoOyY4YOmve+QG66HMj6NzDDKfYuNVj
	 S26tz75HkZ2YgZ7n6PNK0Nx8DiswU0m2ijLgG4a9vpQd3dpvDxgZJrtgE5MXgEXpsnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qu7iRVsK;
	arc=none smtp.remote-ip=74.125.229.132
Received: from mail-dl2-f4.google.com (mail-dl2-f4.google.com [74.125.229.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD668606A31F
	for <linux-openrisc@vger.kernel.org>; Sun,  6 Dec 2026 21:58:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD668606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qu7iRVsK
Received: by mail-dl2-f4.google.com with SMTP id a92af1059eb24-1b5e3f5d33eso677408c88.0
        for <linux-openrisc@vger.kernel.org>; Sun, 06 Dec 2026 13:58:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796594322; x=1797199122; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BzJFygjiU6puyyT2mw8NcO/5khX3CYR2qdWJ0sH/sy0=;
        b=qu7iRVsK6V+LdyaVOyR+nxnGQSgBwi4GWA7AlXbS1UpPsYdY5i+drZtEQ8+D8nzWqK
         HduRa8Rj6Q5ZXfK2aTJBINknudzWh1YzT3JYdMnozRIeFPx1CrFi5hdqGtzYkK/UsJUL
         2fkMw/mPASCoO29gnHsPzD7A589gUXqqhfw3f5bOAbI9Xqj2UTSGRBvhEUY94LGitWqO
         T9EN6WT0fZn5dqqDM0p3Z32/GVzYyoNQj39t49+KwPQb7GiIRcdvhIi8rHg8CjNIMjRf
         Nmger5tOASHbrngraJGYBso63ID90BFFH6sPzLRhpmKOGrF8yPUk1Q6u0IyBnC5a3K85
         HSkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796594322; x=1797199122;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BzJFygjiU6puyyT2mw8NcO/5khX3CYR2qdWJ0sH/sy0=;
        b=iDTE1RQQhe31TFShBn8eI7vWJld2WnmlqeMde99KB+gGORhmXoSaaMZeKtz1fTd/2B
         2NDaMz10QrNXzyw9ipsKbiH6rv1F6yxuBvoKANZluYD+2TqC5GgJQWesPrbpNHOkuWRV
         c84R8Df32olIRUJOEo8/uBCibKwPSWFZrlvsKTAgIp+01BDz9AYWGoKVd7PLDwsOSTNZ
         UDNP0DQ8QrqtKwm7gp8vyIcvutO9fkzDbIk0HirW+NGxbCpI6WnK+ul+BzhoTl7cSuL4
         g/kOsNFKs/lVVDvMvsSE8VsBwPjPCcIn6ET3gofXoWYc6mevqE3K/SIKid8ZdfoM3ZXC
         zxtg==
X-Forwarded-Encrypted: i=1; AL+hErGhyCLBVy/AMQJ+MRGd67vtIb/nqyzGrIGdqMqufUeAA14c6LDzbixt4wZ6jMVUqSA9ukfBzFjGRI6jMrDFmQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uESy1qXPkV7vX8DqVguTjjkBY7+Sjs1yBTR8iDUmsLNteI1abBE
	j1tbtBr23G8wrX2Iivs9fP3NQECIb2eJtoivFhYrAGZ3yBVXLbOPtUtd
X-Gm-Gg: AZFdTZe2ii0Zrb4JTIfOUqJg/XI359p2IUtAI8mSXLjumagzDOXGhUf3JZdsjUJ3ax0
	QF+I3RToHLRKbDhra/BZ41hkYEmWEgBCKIAYxhxbFPbRQw6l7fo2wh67pfMcJtCPMUlgeDqnIYs
	dX9B3T/qrxldQcp6SJblMlowr4NRGUCH6vc5DHxispyAfggVKcKyy7th3Fs4bo7QyVk7zinC51v
	5rlG9E3KMoZuYEaQLMB2JTQhU6G6MALT2xAv3EKhbwslb1HW1GRNHeU8O+R1MfH9K09LCybxrgm
	qHU+bumIkvRRFEco453E03XX9+hT2V+0jqKXnL2BL+djyOEWiD9IYbEPDJuU4LSWz41AFwt8LhL
	E0S74G1n5jGcG2kvXjFSHqyKVdZVx1Eg5dfEB9N9LDqEbS9bVQQCWSSTz91LX7YTxtnXaMZsTFM
	tUMmMlfJvK7/wdabOFasaWumeFDI5WML8MeoblTQ5x68/s3eJGKNAq/FH369OHTWl51N6Ho8gnM
	9OgGs/xQOkybqOHuCQB6aGhCCWjwwnCZO7RR5nk/0TB42gUWd7C8mQpftiCjDSKXZ/7ZYfrmIPD
	4Qa7aINwWcgAk/MlzQuohUfAOXbrMhKG/ZMfmDWxgVjEDAaZ6zL+qIOoCjhnZQVy2yR6zLozZe+
	SmxCLKuRzKXwjsUAWun+DEm5h93EuuBsFxP21eeWknomiPU1UqLl7JXwA1wzJ7PxmVfPglIzxe2
	H5HS5aDLldSWUuAwNvl4s=
X-Received: by 2002:a05:7300:430b:b0:384:988d:6ec2 with SMTP id 5a478bee46e88-387521f68dfmr14648409eec.33.1796594321777;
        Sun, 06 Dec 2026 13:58:41 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm57886971eec.18.2026.12.06.13.58.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:58:41 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: Radu Rendec <radu@rendec.net>,
	linux-arm-kernel@lists.infradead.org,
	linux-openrisc@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Baruch Siach <baruch@tkos.co.il>,
	Andrew Lunn <andrew@lunn.ch>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Jonas Bonn <jonas@southpole.se>,
	Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>,
	Stafford Horne <shorne@gmail.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Subject: [PATCH] irqchip: replace GPLv2 license headers with SPDX-License-Identifier
Date: Sun,  6 Dec 2026 13:58:33 -0800
Message-ID: <20261206215838.253587-1-enelsonmoore@gmail.com>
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

Many irqchip-related files contain GPLv2 boilerplate text in their
header comments. Replace this text with SPDX-License-Identifier
comments. Also take the opportunity to fix a few formatting issues
noticed while reviewing these changes.

These changes were largely scripted.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 drivers/irqchip/irq-atmel-aic-common.c | 5 +----
 drivers/irqchip/irq-atmel-aic-common.h | 5 +----
 drivers/irqchip/irq-atmel-aic.c        | 5 +----
 drivers/irqchip/irq-atmel-aic5.c       | 5 +----
 drivers/irqchip/irq-digicolor.c        | 5 +----
 drivers/irqchip/irq-dw-apb-ictl.c      | 5 +----
 drivers/irqchip/irq-mvebu-gicp.c       | 5 +----
 drivers/irqchip/irq-mvebu-icu.c        | 5 +----
 drivers/irqchip/irq-mvebu-odmi.c       | 5 +----
 drivers/irqchip/irq-mvebu-pic.c        | 5 +----
 drivers/irqchip/irq-ompic.c            | 6 +-----
 drivers/irqchip/irq-orion.c            | 5 +----
 drivers/irqchip/irq-sun4i.c            | 5 +----
 drivers/irqchip/irq-sunxi-nmi.c        | 5 +----
 drivers/irqchip/irq-ts4800.c           | 5 +----
 drivers/irqchip/irqchip.c              | 5 +----
 drivers/irqchip/spear-shirq.c          | 6 ++----
 include/linux/irqchip.h                | 5 +----
 18 files changed, 19 insertions(+), 73 deletions(-)

diff --git a/drivers/irqchip/irq-atmel-aic-common.c b/drivers/irqchip/irq-atmel-aic-common.c
index 7a1d60ee0d51..f9d52436b2e4 100644
--- a/drivers/irqchip/irq-atmel-aic-common.c
+++ b/drivers/irqchip/irq-atmel-aic-common.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Atmel AT91 common AIC (Advanced Interrupt Controller) code shared by
  * irq-atmel-aic and irq-atmel-aic5 drivers
@@ -8,10 +9,6 @@
  *  Copyright (C) 2014 Free Electrons
  *
  *  Author: Boris BREZILLON <boris.brezillon@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/errno.h>
diff --git a/drivers/irqchip/irq-atmel-aic-common.h b/drivers/irqchip/irq-atmel-aic-common.h
index 242e62c1851e..0bdd7b985865 100644
--- a/drivers/irqchip/irq-atmel-aic-common.h
+++ b/drivers/irqchip/irq-atmel-aic-common.h
@@ -1,3 +1,4 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /*
  * Atmel AT91 common AIC (Advanced Interrupt Controller) header file
  *
@@ -7,10 +8,6 @@
  *  Copyright (C) 2014 Free Electrons
  *
  *  Author: Boris BREZILLON <boris.brezillon@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #ifndef __IRQ_ATMEL_AIC_COMMON_H
diff --git a/drivers/irqchip/irq-atmel-aic.c b/drivers/irqchip/irq-atmel-aic.c
index 4a7935e75e4d..dcf5f307536b 100644
--- a/drivers/irqchip/irq-atmel-aic.c
+++ b/drivers/irqchip/irq-atmel-aic.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Atmel AT91 AIC (Advanced Interrupt Controller) driver
  *
@@ -7,10 +8,6 @@
  *  Copyright (C) 2014 Free Electrons
  *
  *  Author: Boris BREZILLON <boris.brezillon@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/init.h>
diff --git a/drivers/irqchip/irq-atmel-aic5.c b/drivers/irqchip/irq-atmel-aic5.c
index efc791da5832..f09086752276 100644
--- a/drivers/irqchip/irq-atmel-aic5.c
+++ b/drivers/irqchip/irq-atmel-aic5.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Atmel AT91 AIC5 (Advanced Interrupt Controller) driver
  *
@@ -7,10 +8,6 @@
  *  Copyright (C) 2014 Free Electrons
  *
  *  Author: Boris BREZILLON <boris.brezillon@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/init.h>
diff --git a/drivers/irqchip/irq-digicolor.c b/drivers/irqchip/irq-digicolor.c
index eb5a8de82751..6920c2abc94f 100644
--- a/drivers/irqchip/irq-digicolor.c
+++ b/drivers/irqchip/irq-digicolor.c
@@ -1,13 +1,10 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Conexant Digicolor SoCs IRQ chip driver
  *
  * Author: Baruch Siach <baruch@tkos.co.il>
  *
  * Copyright (C) 2014 Paradox Innovation Ltd.
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/io.h>
diff --git a/drivers/irqchip/irq-dw-apb-ictl.c b/drivers/irqchip/irq-dw-apb-ictl.c
index b3673bc1205c..b56eb2414d7f 100644
--- a/drivers/irqchip/irq-dw-apb-ictl.c
+++ b/drivers/irqchip/irq-dw-apb-ictl.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Synopsys DW APB ICTL irqchip driver.
  *
@@ -5,10 +6,6 @@
  *
  * based on GPL'ed 2.6 kernel sources
  *  (c) Marvell International Ltd.
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/io.h>
diff --git a/drivers/irqchip/irq-mvebu-gicp.c b/drivers/irqchip/irq-mvebu-gicp.c
index 10ff1f49425e..6b7868ffaa4d 100644
--- a/drivers/irqchip/irq-mvebu-gicp.c
+++ b/drivers/irqchip/irq-mvebu-gicp.c
@@ -1,11 +1,8 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Copyright (C) 2017 Marvell
  *
  * Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/io.h>
diff --git a/drivers/irqchip/irq-mvebu-icu.c b/drivers/irqchip/irq-mvebu-icu.c
index 74ccf72497e0..e5da7568baf9 100644
--- a/drivers/irqchip/irq-mvebu-icu.c
+++ b/drivers/irqchip/irq-mvebu-icu.c
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Copyright (C) 2017 Marvell
  *
  * Hanna Hawa <hannah@marvell.com>
  * Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/interrupt.h>
diff --git a/drivers/irqchip/irq-mvebu-odmi.c b/drivers/irqchip/irq-mvebu-odmi.c
index 94e7eda46e81..9cf3e59a5a67 100644
--- a/drivers/irqchip/irq-mvebu-odmi.c
+++ b/drivers/irqchip/irq-mvebu-odmi.c
@@ -1,11 +1,8 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Copyright (C) 2016 Marvell
  *
  * Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #define pr_fmt(fmt) "GIC-ODMI: " fmt
diff --git a/drivers/irqchip/irq-mvebu-pic.c b/drivers/irqchip/irq-mvebu-pic.c
index b33f08eed98f..b03813ad348f 100644
--- a/drivers/irqchip/irq-mvebu-pic.c
+++ b/drivers/irqchip/irq-mvebu-pic.c
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Copyright (C) 2016 Marvell
  *
  * Yehuda Yitschak <yehuday@marvell.com>
  * Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/interrupt.h>
diff --git a/drivers/irqchip/irq-ompic.c b/drivers/irqchip/irq-ompic.c
index f0e0b435bb1d..8431ea072715 100644
--- a/drivers/irqchip/irq-ompic.c
+++ b/drivers/irqchip/irq-ompic.c
@@ -1,13 +1,10 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Open Multi-Processor Interrupt Controller driver
  *
  * Copyright (C) 2014 Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>
  * Copyright (C) 2017 Stafford Horne <shorne@gmail.com>
  *
- * This file is licensed under the terms of the GNU General Public License
- * version 2.  This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
- *
  * The ompic device handles IPI communication between cores in multi-core
  * OpenRISC systems.
  *
@@ -55,7 +52,6 @@
  *   | ompic  |<===/    | Device |<===/
  *   |  IPI   |         +--------+
  *   +--------+*
- *
  */
 
 #include <linux/io.h>
diff --git a/drivers/irqchip/irq-orion.c b/drivers/irqchip/irq-orion.c
index dddbc05917c0..47bda261f243 100644
--- a/drivers/irqchip/irq-orion.c
+++ b/drivers/irqchip/irq-orion.c
@@ -1,11 +1,8 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Marvell Orion SoCs IRQ chip driver.
  *
  * Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/io.h>
diff --git a/drivers/irqchip/irq-sun4i.c b/drivers/irqchip/irq-sun4i.c
index b095d45da75d..54f24c08388c 100644
--- a/drivers/irqchip/irq-sun4i.c
+++ b/drivers/irqchip/irq-sun4i.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Allwinner A1X SoCs IRQ chip driver.
  *
@@ -8,10 +9,6 @@
  * Based on code from
  * Allwinner Technology Co., Ltd. <www.allwinnertech.com>
  * Benn Huang <benn@allwinnertech.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/io.h>
diff --git a/drivers/irqchip/irq-sunxi-nmi.c b/drivers/irqchip/irq-sunxi-nmi.c
index 3a5e81ddcb7c..717bb375e987 100644
--- a/drivers/irqchip/irq-sunxi-nmi.c
+++ b/drivers/irqchip/irq-sunxi-nmi.c
@@ -1,11 +1,8 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Allwinner A20/A31 SoCs NMI IRQ chip driver.
  *
  * Carlo Caione <carlo.caione@gmail.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #define DRV_NAME	"sunxi-nmi"
diff --git a/drivers/irqchip/irq-ts4800.c b/drivers/irqchip/irq-ts4800.c
index 1698cd8a43a4..dc4963d07720 100644
--- a/drivers/irqchip/irq-ts4800.c
+++ b/drivers/irqchip/irq-ts4800.c
@@ -1,11 +1,8 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Multiplexed-IRQs driver for TS-4800's FPGA
  *
  * Copyright (c) 2015 - Savoir-faire Linux
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/interrupt.h>
diff --git a/drivers/irqchip/irqchip.c b/drivers/irqchip/irqchip.c
index 689c8e448901..0cbd36eebf3e 100644
--- a/drivers/irqchip/irqchip.c
+++ b/drivers/irqchip/irqchip.c
@@ -1,11 +1,8 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Copyright (C) 2012 Thomas Petazzoni
  *
  * Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/acpi.h>
diff --git a/drivers/irqchip/spear-shirq.c b/drivers/irqchip/spear-shirq.c
index 576e55569d77..063f256f44a4 100644
--- a/drivers/irqchip/spear-shirq.c
+++ b/drivers/irqchip/spear-shirq.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * SPEAr platform shared irq layer source file
  *
@@ -6,11 +7,8 @@
  *
  * Copyright (C) 2012 ST Microelectronics
  * Shiraz Hashim <shiraz.linux.kernel@gmail.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
+
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
 #include <linux/err.h>
diff --git a/include/linux/irqchip.h b/include/linux/irqchip.h
index bc4ddacd6ddc..b86f8524e32d 100644
--- a/include/linux/irqchip.h
+++ b/include/linux/irqchip.h
@@ -1,11 +1,8 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /*
  * Copyright (C) 2012 Thomas Petazzoni
  *
  * Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #ifndef _LINUX_IRQCHIP_H
-- 
2.43.0

