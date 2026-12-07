Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796603353;
	b=HvG5W00+XYRjCCRo/KsbCZpd4R5tdiK/2a7AW9J9GZpAYhgOZfMJM9kcADrjduPdQpGv
	 GeoHmsmDDfOahBtpQGbPDgzED5ib4KYELnYngtql88dBuhZsN2ICom7bRleEnML/kPh8X
	 gtWkvbgZatk/3h8xvb9iOBHV0E9jMFrv2C7sYMJCWaoT4KgXErQSUSvCpUk8dveHh0VTr
	 Uyjb8AzNLYpodGjyGmKg0ZfzHTA1ejV+NTvzWkAIA/joL7mg7qJHcjHU+sTxnok4jcQUs
	 qes0Oq9EhRtzHitG9uI2ZHbElwMWP6Hhn7Wm+oBO1Z8DU1AeTDjasdS4HbDNX8gyiLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796603353;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=l6G0I+pIjhX69d/OFhNWtziY5lxpHfAbMI1ImxpnDqk=;
	b=dK1zQbyqAqv+I+6vhga85D83Ka/IUkOk5lsFiRgrbD/0gGxaENBhC8BvU78AGtpAwqDg
	 qIFOJtZSwN0d/kpb3YVI/PAI9SfvtP/2oo5bUfVHAhoOK9s8IeorblZKHS6qYcZRTskYf
	 e+AjpqCTjy2SuFOPXI2o6V7HrdX4gfwnZbWA36tzu5RHNUiFQ6uQxJwpsMFiWeA8twKgN
	 U7F9fquoe88YsWiGmAA0yDkTGnhBvvr5rxxpLNzi0bevbdmHRnpiZBczIQI6aahXffmWY
	 9KuBQDBBNUrPWYndEL0duCZQ5Jpv9ZdeMs3U5iO6eCmk1l8FMmaESNabAN1ZEfI+Xuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dCCNY5L4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB4B5606A31F;
	Mon,  7 Dec 2026 00:29:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dCCNY5L4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43CA61F00936;
	Mon,  7 Dec 2026 00:29:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796603353;
	bh=l6G0I+pIjhX69d/OFhNWtziY5lxpHfAbMI1ImxpnDqk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dCCNY5L48BdXr8xzhBjT20mhmS/3Hj7oeKKsZkdnl8053jLTDW6dkpUAqMSvQG/M2
	 jvPg95A2/b6bRt3r6mtckVfHxSRtkIf1tNkM9WE3z2+RqtoJ/GvXf/37a1JxfqJ5Nk
	 fwWQe5cPmIpxC6yDstpZw9xGd69qZQYiXeTyDcbtkUebF+58dHlLquKEsiQ8FXtgSh
	 9929+KJXp3eH2Jpm8R7NhpdGEjccGBaZd0xk5gPD7OcNOwcedv4Ct+AYHLzKzUfIxZ
	 EJ+ZHTgS8qVadb5XwybsNrXPq2UDeRkZaZDG922QS8ep8GbEDAghajMfTClwgkr1oM
	 cEvjFNVij7HDw==
From: Sasha Levin <sashal@kernel.org>
To: Matthew Wilcox <willy@infradead.org>
Cc: Stafford Horne <shorne@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>,
	Jonas Bonn <jonas@southpole.se>,
	Mark Brown <broonie@kernel.org>,
	kernel test robot <lkp@intel.com>,
	linux-mm@kvack.org,
	linux-openrisc@vger.kernel.org,
	linux-next@vger.kernel.org
Subject: Re: [PATCH 1/1] openrisc: include asm/page.h before folded pgtable headers
Date: Sun,  6 Dec 2026 19:29:10 -0500
Message-ID: <20261207002910.2387473-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <aucp6NrW64B30tO0@casper.infradead.org>
References: <7e6799e4a26d4c87b28bfe1d0bab7d54.1@linux-foundation.org> <aubrobg1lV24DH4h@antec> <aucp6NrW64B30tO0@casper.infradead.org>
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

On Sun, Nov 01, 2026 at 12:00:40PM +0000, Matthew Wilcox wrote:
> On Sun, Nov 01, 2026 at 07:34:57AM +0000, Stafford Horne wrote:
> > Thanks for this I will queue this.
>
> No, I'll take it.

I don't think this ended up happening :)

Getting some reports from bots:

  https://lore.kernel.org/r/20261206040641.Nb47kTrh-lkp@intel.com/

The patch seems to still apply and solve the issue.

-- 
Thanks,
Sasha
