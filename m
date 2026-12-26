Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E44E1606A320
	for <linux-f2fs-devel@archiver.kernel.org>; Sat, 26 Dec 2026 03:16:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=IAPOucRJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=S6brRsL7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Nl5WlXiX;
	dkim=neutral header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=i9oqtLyr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=2f9hmbIgjD2o4asedz6+5JaewD51jX7iDJNVAMFfAZY=; b=IAPOucRJxVvABxLiteEwnVhPsB
	lQnEaE5mWFbfc8KAjpvZiautwpCTM8ICdCXlujhgjV63PWbqnTnX3l+1l6P6i/V/OjMB4JCtGeqxr
	Sn++5P1i+zSteZdIHH1pZsksn30S0D1bYL9SER2N8MwGcSnkh/Mol8Z+XKstwhlz4N1w=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xhIGO-000000004vC-2f8W;
	Sat, 26 Dec 2026 03:16:08 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <laveeshb@laveeshbansal.com>)
 id 1xhIGN-000000004uz-0b3d
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 03:16:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=3tdoIioeyltsWbZb5haimC87JSie5WYmzJmzz8JJPJ4=; b=S6brRsL7x86REC0e2ERG9x8nSp
 PS3tmiCvGx683xU2P2GCJwJ9YXfKNo6PaxSnvOy3vcMlMHhDO2VorW0V11uqby/WGwyhXXIm0q+/W
 dD7rrQL5lR6aM4ii32wGH5XXNjGu3FpZ10ZIdgKvodFjMSmAT6K48j2NFufaRFN0ZKZ0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=3tdoIioeyltsWbZb5haimC87JSie5WYmzJmzz8JJPJ4=; b=Nl5WlXiX8S+JWZqJOTxyaTMWtc
 NkRZYeJx5tlmkpV+Ca0fcTRlZXAv+uD9SvkUSvypt/MM2Rkgzl4NuqMawj/3/Y0Y0p0LEKOK0uxDJ
 CZqsmmV8m4DwknY4RQe+QCg7I6Hk1ndjO6a2rl/olw2qIlycnv5UnNhrrshWqTNNd2vw=;
Received: from sender6-op-o15.zoho.com ([165.173.180.15])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xhIGM-000000000pw-2x9l
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 03:16:07 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1798254944; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=UsdxY0ZquPm1ZccPem1LbzjzYkCvwN9wmOMqUx8U4aJ0S5+cGaekbjELkOwzRjat03+bWwBhqSN9jqSgC8DPJpRjKhYTjSfZ+hKo8RBbUFmj38stFE8+gRB2GR3C8lqKqEAeZZOqdGZxJ9H59951urnyvJ+rfDNL9MeUSqW1WKc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1798254944;
 h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=3tdoIioeyltsWbZb5haimC87JSie5WYmzJmzz8JJPJ4=; 
 b=A382H6baN3Nz2m8K+C65ZMoz5Nzqx52KzINpClF7fdX/B+NYxaEpKWd7qnCo65a5fRy2e+Ug9iC2fGFoHHtfx7WbhEriGq76m9bCioSKgWX+D1JuPnedgij5Ce7A2MHsTD9QiB1tAlOYPQe5kYf5yxx9jhl01IDIWgpBjlHTn4w=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=laveeshbansal.com;
 spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
 dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256;
 b=i9oqtLyrQjUBaMTvzZraB8Tpd6X3TcY2kexBMKsSBIO9h7VAHZX1xSCfWOvhVwSmz7F9AMYCQQRHlzbXIRdpUtMz+GuSjWTnALUvzPDEDz1cPNS6LXYUx6emobdE83MyKDxcEQmtsnXMG7nZiOqAr7UfjksVw+LxLm7417jEknE=;
 c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1;
 bh=3tdoIioeyltsWbZb5haimC87JSie5WYmzJmzz8JJPJ4=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798254941530248.31070176514322; 
 Fri, 25 Dec 2026 19:15:41 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Eric Biggers <ebiggers@kernel.org>
Date: Fri, 25 Dec 2026 19:15:32 -0800
Message-ID: <20261226031532.71214-2-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261214022608.72385-2-ebiggers@kernel.org>
References: <20261214022608.72385-1-ebiggers@kernel.org>
 <20261214022608.72385-2-ebiggers@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ZohoMailClient: External
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhIGM-000000000pw-2x9l
Subject: Re: [f2fs-dev] [PATCH 1/5] blk-crypto: Use RCU and hlist_nulls for
 keyslot lookups
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org,
 linux-fscrypt@vger.kernel.org, linux-ext4@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 06:26:04PM -0800, Eric Biggers wrote:
> If keyslot_program() fails, the slot is
> returned to the front of idle_slots with no key mapped rather than
> keeping the previous mapping as the code did before.  This is harmless
> (and arguably safer, since the slot's hardware state after a failed
> programming attempt is indeterminate anyway), as the old key will simply
> be reprogrammed if needed again.

This also fixes a crash. I ran these steps on arm64 with dm-inlinecrypt
and blk_crypto_fallback.num_keyslots=1:

  1. Write with a normal key.
  2. Write to a second device whose key has identical XTS halves. It
     fails as expected.
  3. Write with the normal key again, on the first device.

On mainline 86d355d34e65, step 3 crashes with a NULL pointer dereference
in crypto_skcipher_encrypt(). With only this patch applied on top, it
works.

IMO this merits a call out in the commit message.

Thanks
Laveesh


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
