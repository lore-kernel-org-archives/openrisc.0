Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796222216;
	b=sBvheAVaGunKniH+Mzi0LTEwDtRANKxWUyfBqeIKLWesJQytrIBcmlLHL/sM/5SSwXeG
	 G11L5T0ESpbioCJYhFbCdR+rxLimRfC8uQAM0l1O49FnnPL28eT2hNI/qUt6VN9cblgIN
	 ZPaYogE4cSij6eJcV5+mx2g2Qyjv5KVEe8yDqBVQdN1nmEU09Ey/MBlzq//MGO3I6yfoh
	 rkRXBxTYDjhcfetUfMNk8QJDniPYMIIQloCv6hOMFQjS9QAZ6Jzuz/xR9Q4C7XdPt8H8n
	 9fImI4folthnjIV5mB8nsni9KLcXxzYmvzxLLcRSan2uL/fghunHs0hxidkv32ISnsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uvmoN7SzOHwUJRHk83+Jje2b0oi9CllS8Th2tQe7slc=;
	b=TjVA7/Z9OjUkrGWUAKQx7RGN77+EsejdMxLJLvL4O4ecY9gx3+HK1RKYy2SByDcnT29R
	 L+wZgofjbb4aX0Sp5PTLL573j1VIIND7x4BKPkTgyYwyKaPrf5NImAGgY2sRCKykYDvmw
	 M+K4YmgCQ3wvlNkoPnkaq9WN7OwndtO/degxIi0Si+SsQAbdcFXFDHFB6E5bWA1PJeCA/
	 mLQjKnhmCr7Ekq5l/AT6+LUgR9ovsT4JC8YPBZNI+q8yKVnjmt8tlrFiAgbmykO2FopQj
	 fouNpmfkJXG3uiFyzapKJwK47CAbk/dG9wWmci7tkySYH7AKi2KeR8mHQXVWsIZn0DQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=ZlDTa7KI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82064606A329
	for <linux-openrisc@vger.kernel.org>; Wed,  2 Dec 2026 14:36:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82064606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=ZlDTa7KI
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso69538795e9.1
        for <linux-openrisc@vger.kernel.org>; Wed, 02 Dec 2026 06:36:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796222214; cv=none;
        d=google.com; s=arc-20260327;
        b=bnC6K61xxiHWvhCnqIGrDQshTWsH/zkYoyA4Zyf2D91lGpEitSmTG2U2yqzhQYUbb+
         0Qdd8ir3S65djmua1b+fJYaNhNb9Hn6PWmISMnMNGzINXqXWUWkGlJyg/tTMogr3Giyg
         xyc9AEePMHh+iGIsysZQQFWSrj0/n9yTJVwJ/APkTEEiU0BhOIm3K3QY3vNuWfsGZYfa
         M2Nh1Sao//O0HwUgM1jXbWKAWIvQVVZJY1GPF3+9sPm2ernBoiDKawenom9kYwcjL62F
         +KL65WD8vvMVxw4X7VuaxstOngTmyesW9s74pqfSk1YqR/zhSZZ01Xb5ttpBAWAwsXJg
         pxYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uvmoN7SzOHwUJRHk83+Jje2b0oi9CllS8Th2tQe7slc=;
        fh=QbBQOhy380iqNIBpOo2MCkjR/WnUNkGgOO2ltLnWqNg=;
        b=OxijK6bFO8bgrIOTNj8EXyZMDdOBKNIawb6FSSoXP+8rBBAWkPVmBuWHu91CePVD2R
         5WcIMIJMtUqJ+kYEcR2zcaR6hqhJCqbrQcZIDUd6q2jdx5lkU+rvPDLpA2mAIvxa/a8q
         OAdibA8g5EgLWMo34KpkVzPGmC9auzqluosjnqwBmDmnj1Vr5TNKIrs92V2SdApFdeIA
         4X3sttSFYRdlFrSeY6oa72dtSY6HA5x59mtiCQDvGf0/AZevs+t2llB7P2VrlozZ8TGq
         v45KSufrmvVbpfdh84C2ITaQeDzOe2LL0auj20R5ZvrrwSeOQaydT67PLcjoywJquAMA
         o3jA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796222214; x=1796827014; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uvmoN7SzOHwUJRHk83+Jje2b0oi9CllS8Th2tQe7slc=;
        b=ZlDTa7KIu+eeSRtbSPGbuH4qvwnyOCtF9ZOR3/+b7BlsU293nWqC8c1K8RVZ/IxYzJ
         0aD1Gy+yk9fsNplmALPhD5HlHMk28TEp2oABD38C6NnTGYr9vVN4UzUoVmIyaHHznPzM
         pG7fS6XOIYAJm6xZTOzCENBXvWTCw1pPPFCw63YBBnzv0b02+tbDCbNjNN0oTjpi7F+j
         t1SUxw/mEB68M7Ds9f3Zgim+puauPCD0T/IjrD0PfDG3UMVuLK7ON49zLL8H2axlHcCl
         8/7T0rLhlVdYgZBpgrmsap+myzdiP+sPmS9CU0w1WWDK72ipwmI8m7vGdp+CfURqHHHQ
         OESQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222214; x=1796827014;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uvmoN7SzOHwUJRHk83+Jje2b0oi9CllS8Th2tQe7slc=;
        b=Obhq23CJg7OhbDtPHEljPNLDLDq2kBTTZzTewQDx1cEuyssRL9Noau1kaA/js78wNz
         E87DdqMSq6SN5e0XS9SqHOc4j+CGAZHWdE3sxZwYmDN8bDIbJQ3SrsylLji2W5X0OBi3
         ZjD3YDBUuURlqvRuhG6Iw0xdUQJpVNlO74nU+Yhl3UOTcyPzwcY5aXzXEW3R6JtmarYf
         1ff6Y7aBSed7xtTCMGpQjgoNykYnCcxhGkr4f2ahAgs9OFX/5RvM1e0XQtutF/4HXz3A
         LnNrTZ8EOXnWrtlC9drsoRj/PaQkYUASCndaQDZOnEScI4Sd/e4iG69yyvsBQYNVRW77
         /b6w==
X-Forwarded-Encrypted: i=1; AL+hErFdccAgOiioIHBL90kBlIkfoij6wUjxgxeEGanzdmejtp7G7mTfcj9MdcepDuvFDowmaV6ycP0Bh5CRAlTj0g==@vger.kernel.org
X-Gm-Message-State: APuU4Z8llPv59vvOpR0W5G64JT0kBGlZt8XGnEcaQZBiUZf8RK1+lzxE
	3FvJopj0wb5FJVXq4uPuZh0NxvniA63cuwFOvzg8jYFYzYjlmDGU6au78xcXEq0MhBE3TM+DzB6
	vPNLHOLyeWsZuJGrGmtrYpjLAE/ZI5gbegwfJmgFYhw==
X-Gm-Gg: AZFdTZeXKpAnnUxLxza3x1qZ4Xi6OMVeCmLh2vQ1jd+FlafvRm32rpQdOOrIgSXQm8a
	pQWfSLb76MOpYCzvOs69JQwCd6Basj2BM3IOa8qCaoU2Y41nJLdmd5IUYdIXErKXM30dUZ2GCY+
	1EqmFXggvCNkkmsOkLaJSMAHgNYYVR6hAKpCcQY3LcN039awjIiqgFjeKfPPqenOQvlpDTy21D5
	GYVSkGYe4yL0SFh5Ke4KmVlHlD70YjXAo3148lOgcuNYiFfxdDjZQtQR07QHs2kv8XTQleF3HxI
	D6hwnfOgrPty1AjpYBWsC1aMxVbCGqDS+TTrphgaxurvzkistTvP9lcfMA4bI7ayGRG+91Znwcq
	jHgreG9PLTRGl1pg83kNYyupqYHfyYbyNw7oQDEASb7BUiMbOE4xOBB0tQvvHukbbw1BvrplOwN
	sOZMs9DbmkoNDMFrktdec5oeIK1R3Fjcl3kZrhC8nEVFST3cPQsPhbGw==
X-Received: by 2002:a05:600c:64c7:b0:4bb:68b9:f610 with SMTP id
 5b1f17b1804b1-4bb887ffee2mr767556035e9.9.1796222213652; Wed, 02 Dec 2026
 06:36:53 -0800 (PST)
X-Mailing-List: linux-openrisc@vger.kernel.org
List-Id: <linux-openrisc.vger.kernel.org>
List-Post: <mailto:linux-openrisc@vger.kernel.org>
List-Help: <mailto:linux-openrisc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-openrisc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-openrisc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-openrisc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com> <20261201-dummy_ptxp3-v4-9-9dec1da6a49a@arm.com>
In-Reply-To: <20261201-dummy_ptxp3-v4-9-9dec1da6a49a@arm.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 2 Dec 2026 20:06:42 +0530
X-Gm-Features: Aa3M54pao9K9wql_N45GKeyc0PHc-VugHBlfJcqDzi-GKBAvUpWGWCjBhnlcoDI
Message-ID: <CAAhSdy3LNa884g5rLf6azM2VdU_oat04kwxtqdTeAS-8iifczw@mail.gmail.com>
Subject: Re: [PATCH v4 09/20] RISC-V: KVM: Don't pass stack copies of pXd to pXd_offset()
To: Yeoreum Yun <yeoreum.yun@arm.com>
Cc: Russell King <linux@armlinux.org.uk>, Huacai Chen <chenhuacai@kernel.org>, 
	WANG Xuerui <kernel@xen0n.name>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
	Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Tianrui Zhao <zhaotianrui@loongson.cn>, Bibo Mao <maobibo@loongson.cn>, 
	Atish Patra <atish.patra@linux.dev>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Jonas Bonn <jonas@southpole.se>, 
	Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>, Stafford Horne <shorne@gmail.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	loongarch@lists.linux.dev, linux-mips@vger.kernel.org, 
	linux-arch@vger.kernel.org, linux-mm@kvack.org, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linux-openrisc@vger.kernel.org, Muhammad Usama Anjum <usama.anjum@arm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 10:38=E2=80=AFPM Yeoreum Yun <yeoreum.yun@arm.com> w=
rote:
>
> The behaviour of pXdp_get() will change with generic compile-time folded
> page tables. To prepare for that, rework get_hva_mapping_size() to avoid
> passing the address of a stack copy of a pXd to pXd_offset(), so that
> the folded entries' value is ignored.
>
> Replace these uses of stack-based pXd values with pXd_offset_lockless().
> There should be no functional change.
>
> Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c=
9@kernel.org/
> Tested-by: Muhammad Usama Anjum <usama.anjum@arm.com>
> Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
> Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>

LGTM.

Reviewed-by: Anup Patel <anup@brainfault.org>

Regards,
Anup

> ---
>  arch/riscv/kvm/mmu.c | 20 ++++++++++++--------
>  1 file changed, 12 insertions(+), 8 deletions(-)
>
> diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
> index 738d9ee1eac9d..5d5225f006ee5 100644
> --- a/arch/riscv/kvm/mmu.c
> +++ b/arch/riscv/kvm/mmu.c
> @@ -450,10 +450,10 @@ static int get_hva_mapping_size(struct kvm *kvm,
>  {
>         int size =3D PAGE_SIZE;
>         unsigned long flags;
> -       pgd_t pgd;
> -       p4d_t p4d;
> -       pud_t pud;
> -       pmd_t pmd;
> +       pgd_t *pgdp, pgd;
> +       p4d_t *p4dp, p4d;
> +       pud_t *pudp, pud;
> +       pmd_t *pmdp, pmd;
>
>         /*
>          * Disable IRQs to prevent concurrent tear down of host page tabl=
es,
> @@ -469,15 +469,18 @@ static int get_hva_mapping_size(struct kvm *kvm,
>          * value) and then p*d_offset() walks into the target huge page i=
nstead
>          * of the old page table (sees the new value).
>          */
> -       pgd =3D pgdp_get(pgd_offset(kvm->mm, hva));
> +       pgdp =3D pgd_offset(kvm->mm, hva);
> +       pgd =3D pgdp_get(pgdp);
>         if (pgd_none(pgd))
>                 goto out;
>
> -       p4d =3D p4dp_get(p4d_offset(&pgd, hva));
> +       p4dp =3D p4d_offset_lockless(pgdp, pgd, hva);
> +       p4d =3D p4dp_get(p4dp);
>         if (p4d_none(p4d) || !p4d_present(p4d))
>                 goto out;
>
> -       pud =3D pudp_get(pud_offset(&p4d, hva));
> +       pudp =3D pud_offset_lockless(p4dp, p4d, hva);
> +       pud =3D pudp_get(pudp);
>         if (pud_none(pud) || !pud_present(pud))
>                 goto out;
>
> @@ -486,7 +489,8 @@ static int get_hva_mapping_size(struct kvm *kvm,
>                 goto out;
>         }
>
> -       pmd =3D pmdp_get(pmd_offset(&pud, hva));
> +       pmdp =3D pmd_offset_lockless(pudp, pud, hva);
> +       pmd =3D pmdp_get(pmdp);
>         if (pmd_none(pmd) || !pmd_present(pmd))
>                 goto out;
>
>
> --
> 2.43.0
>
