Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCAD2606A32F
	for <linux-f2fs-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:54:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Iq0Ec3NV;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=TSS5v67h;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=HIZRSGDB;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wmnd8sS3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:To:Message-ID:Date:From:In-Reply-To:References:MIME-Version:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=wKwciRCDPikSIz9ChN/bYsqJ42JTsJyzsgZFC6uI0gc=; b=Iq0Ec3NViLgAOeGdupYLJ91Yd2
	KIfHRWo9p81wSzKu+bGUEc4hg+aQjSsTqzVnSNP9wOUUFhQ0EN4lkVUwlfPXReRqHodGR4oTwGVTC
	ASbSswPmqIRcgLw/+fp6n4NvXPDUgSFUgeYP+GhOMY18ZKJ1/649dk6iBveUq2JryAQs=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xZQvq-000000005xs-3M3j;
	Fri, 04 Dec 2026 10:54:26 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <dennylin0707@gmail.com>) id 1xZQvd-000000005wq-12zP
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 10:54:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:Subject:Message-ID:Date:From:
 In-Reply-To:References:MIME-Version:Sender:Reply-To:Content-Transfer-Encoding
 :Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=IWKu1DSFSLa0Z3TTePfVJp3wWVrJ6ljxiAOlV4ppCB8=; b=TSS5v67hYh1hTXe3/MMWM1aCJQ
 fxMqbXt2ReXgmYw99FiId3RlzCN9aa4rMD4o+KezyZOkbFTK2N6IW0UiT6LuPtGDIDLy3ykhufsDH
 FsY2Dd0rssQ49OYLrx3L1wHNVdSIOxxqQHPVIkaj5CNf9KkI5kQyaVgWEXG108gqgFuo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
 MIME-Version:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=IWKu1DSFSLa0Z3TTePfVJp3wWVrJ6ljxiAOlV4ppCB8=; b=HIZRSGDBil7LvnGHz+WndDnTek
 tjvQNb+8o9Q9SFfvTHFUSzrihapmRFN6V0MyRwu3a/kt+iSaUhQsLvjhYI2hf25q0ihkeBO5rSb69
 oOz9eBMs0YzRgXs0JDZ209DPOfQFqtoCfLP0a4Gmvs0UgRG0pITw0O4zVVJa635jdWQ8=;
Received: from mail-oo2-f7.google.com ([74.125.231.135])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZQvc-000000006F9-3dDh
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 10:54:13 +0000
Received: by mail-oo2-f7.google.com with SMTP id
 46e09a7af769-861b66a5ac3so156016a34.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Fri, 04 Dec 2026 02:54:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796381647; cv=none;
 d=google.com; s=arc-20260327;
 b=iu6ZzrjJ0R3l2+hqu4+yb+37968il+wTiYRi5amUE/easzaUcEnCZZyFwl4AwNvOmU
 QGMKWTSeFtHUDEhKH5rUPVxIedLKVeGmlnBrLTDIyCIcRXD428NqdeT6TYaFjBcSzEYU
 un9NrYOmLMHtPOwWRGnakHuTDdT22V32w4/MewgJxZinKbR5m/5r0e6y6nixjBX2y8dh
 Ufr0nGSstaOwL29cAdfMGxXGLK+F5dznX9azXWSygMzHdOG59/nHY7ouNvh4q9Vp2pw+
 08X5+TEM+KNNbX0Fz8k0yGRyhgliMpC5u7/3IxvKLsqTipbCdHka5fzT9oFgi9SJQyph
 kpTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=IWKu1DSFSLa0Z3TTePfVJp3wWVrJ6ljxiAOlV4ppCB8=;
 fh=XRlMoQdMO7we/e3ujofXDohIIVa5RSE2BlgQOah8/Ig=;
 b=PhGfMMtbEPdNjrt6OW+a5yLrqs8EcWmbEfx56KMlHuMkH4BMoYEAKslPinczjo956M
 aq3QNRAmGKFuCDP/eE+undJl4y1PiD1kJ8ot2mJTkPVqOry30OJp/C+JBbkubIH0JeCY
 oyytjuXkRaGyzOmfDyjTe0fLs6CAelAq6k5PL2jv7XK8BP+7v181oLRtnLOVe6mmwFy6
 cpWCgNi1z6Q0b+LXTJeHS4eZjeFcCothFAYDbBySEFl86fvgk4e+uS4hor30sJCiwJVd
 6RNmlQJRJ+aESEtG6YeW9AVbX4ZuuNofvXqWdG1HkhLn0OOrq39L3mqORFpgO2Tp6D17
 ilWQ==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796381647; x=1796986447; darn=lists.sourceforge.net;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=IWKu1DSFSLa0Z3TTePfVJp3wWVrJ6ljxiAOlV4ppCB8=;
 b=wmnd8sS3K6A/A1z2wttV5BFLzQszolp0mCp83OpELkrkZp/lweaK36/ilZg2QxsCMO
 TLxX1ee6dYb/rASi+KlPj2Q44B/08HjKeHGPSx31VHCqfLc56fEdB8WodSWYhRW5Vyc+
 Sio31pgwN2XQI6/bT4gSGAumfJozeeTDeq1jbwia/qcjnZjHQF9JJljN1/B0khK/DeEJ
 tpj1QFbqCLrzWxW3ZUqS4LNUObQLihsIjTsnPSNHKBogKwM2SJ1kkIv0iP80qKTspG5p
 Au4RL8in/JdHyCPmpyKtnmo6LNFUDttgfTXafJpKRmoQ/3Sft2bNJagioZj/Y22RPIsx
 FC1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796381647; x=1796986447;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=IWKu1DSFSLa0Z3TTePfVJp3wWVrJ6ljxiAOlV4ppCB8=;
 b=Dlj9abhVnn2ozetXAgXeOlLXEZTlluwzo30Ke/YYRRqOYDy7FSUubyoVWt2s8h3+vd
 Ckarmy8ctSs1YuYD/SqWFnMBGcSHKSj/yFG05EaqTU4nnmmYDIXY5gRJI3blsZTXlSb6
 xBDm/bwBQs/php6Gf8XDeaHOZ0jfzhM7Thrct02UI+yLJc4hje2/iR55JUhZYeHRPFr8
 7j7GuJBtMm2wKtWDqOjkWAjUjBAYh4c1YJRkTjLzAVYrmlAuMdytewNkN0W8LazeM4nD
 /u98QIsLvULFO+jIg1HyNFp58lH/aYXd224jtzwWhfapOEsXwXLMyww5x3vhER/uIwd8
 6UBQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFdyNbhTnKmagcgQxVQpVZesHZLDPrW30GwulCkzwMYHWwNgJ2TeRUZP/s+dlCUTNkrCphKA+/8NdeQY3gleNwF@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9rKvV7q/FwE/OuHS4HQVymULrkpZe5NPfHGapP5aEsgI52IxwY
 O3/322AAoRuOGeiMt7/Ji1jmYGKR2szTl5tdeZhxS7EUVIAnCCSTYNpiA7zFHjRi0ZDAwt4pjvj
 e86QvXomnxMiJZ89nJByECaqMkZR8R9H66LTJEhs=
X-Gm-Gg: AZFdTZcAKnbar90Xgf8wvaZZ180fsSJieUGffgiE8ItYfmTEcURBin2XNDAd4ExRyVd
 eSitqVbhh0U+ntMFokrhDIBnmbS7GEOYOhlYrYs9mXfiT/prT9xswCnk+THEFPttGjOjNZbeCGL
 ZyYerpo/s+t7wjxq2WjDhJVhGWfsdfGcm13j3fe/JMPvl6E8fqqIzY/xlVx5RLV6oY5KFOuf/ud
 9rYZY460MjO4KILJhvfeJTrJ/BrmirJCGFd2pIGe16J1cEjWBrmlid4YcxALQb1iUynOTQfPoVu
 40Z0/FJgqIVrnpJNWpxHyEnP1yvBnfH6l1ixGctttH7y1ZVmhH2p4kiowK9D5KOh1cSrskAKPGO
 QI6GRdQ8Obmqce5eozaCrbdaSNRXomvNNg01k23bq4V1O3I7h/J0SVNQkzcH8OVCIqiEwJs1jbX
 FqfTyxG7B+jsF0ay6hpHjDSFV1V2LRy8Pd1musyedX6syhNguqU71S
X-Received: by 2002:a05:6820:80e:b0:71a:fe11:aa36 with SMTP id
 006d021491bc7-71bf21c08f5mr1221183eaf.63.1796381647001; Fri, 04 Dec 2026
 02:54:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120083857.40170-1-dennylin0707@gmail.com>
In-Reply-To: <20261120083857.40170-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 4 Dec 2026 02:53:56 -0800
X-Gm-Features: Aa3M54pcBYAoTiThxVTfni4XkssUbc47aiux_bMLwc5cwGUqReqDmO5QAqcDv9M
Message-ID: <CAGEkeHc5GaxoUzQBRyQ=zieQ+___v0pbDRyTLhNn4x7hZq30LA@mail.gmail.com>
To: jaegeuk@kernel.org, chao@kernel.org
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xZQvc-000000006F9-3dDh
Subject: Re: [f2fs-dev] [PATCH] f2fs: reject immutable and append-only files
 in atomic replace
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: linux-kernel@vger.kernel.org, daehojeong@google.com,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 20, 2026 at 12:38 AM Hungyu Lin <dennylin0707@gmail.com> wrote:
> F2FS_IOC_START_ATOMIC_REPLACE truncates the file when the atomic write
> starts, and the commit drops the old blocks. It only checks that the
> file is open for writing and that the caller owns it. It does not look
> at the inode flags.
>
> An append-only file can be opened for writing with O_APPEND, so the
> owner of such a file can remove the data that is already there, which
> ftruncate() and open() with O_TRUNC do not allow.

Chao, gentle ping. Could you take a look?

Thanks,
Hungyu


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
