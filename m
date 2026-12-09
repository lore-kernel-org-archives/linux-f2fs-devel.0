Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0A4A606A330
	for <linux-f2fs-devel@archiver.kernel.org>; Wed,  9 Dec 2026 12:21:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=iHp3kPtg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=fhrQ0Jb2;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=D6nWVQgP;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lXYrlven
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QAtbZTvNrRDDIOzgnMdsqWu1KIYINrJInEQ6twdtmzE=; b=iHp3kPtgDzHhQ6
	2ZzPaKXoeDvaWVrkY/Gg3bNyp9cwRrSznPB57NGMffSz5d3hFEQwKhvIXkisnv8rwOz8Vko1pi3jb
	FHzZe4zbc4+02FFEIhMDLtJOU+2vS4wyIn32afha6OXdKEHgWdsKDkvIR/bd8Qk6kCW87W2PS4GyC
	1dI=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbGfW-000000006at-2Lb8;
	Wed, 09 Dec 2026 12:21:10 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xbGfV-000000006am-24Bw
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 12:21:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=f+FrbydcKwj7h6WSp8kt6o8dyQkWcuUZTgS1GSbILw8=; b=fhrQ0Jb28Mla5+1he5CveRwWwM
 aUwJam2W66zlBdwjJvmdyqlQ+ELTloEb4VV5sym9zn0gIoU+1wWSBNWezJ/bELEA+DbWbatKj8Sw/
 eBkZv1owzc80i6s9oFlbd4KXCfLfjL37InVXg8wqiCxBd3S9iRhIDMubKnViP0Ncx5Z8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=f+FrbydcKwj7h6WSp8kt6o8dyQkWcuUZTgS1GSbILw8=; b=D6nWVQgPgWZh3gE+RUjHL9QK/0
 8Lvk3RmoqZLGhOwXgdTLBL+Xn+/YEEux/XYBOgCt445RqOlyIufrtjRsI1c3sD+aKpiq1jVvqxnrw
 XB4GNMJcbukRR/H+nsAClE5KXJNn2uDtDAA5CFnWjb3s8sk/nV5fiD5go55wOCQiimfA=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbGfT-000000000go-3csW
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 12:21:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 81C96413A0;
 Wed,  9 Dec 2026 12:21:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A56D31F00936;
 Wed,  9 Dec 2026 12:21:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796818862;
 bh=f+FrbydcKwj7h6WSp8kt6o8dyQkWcuUZTgS1GSbILw8=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=lXYrlveniRw9QiJGHkGdXlCNe7ASft1t7qCn3enq5rrGA2sltN78mkOuvA5rLQM8P
 r1kgURsTIg+yZavHyJVzGIwe9fBZCw4igTaKJ8aYDXb+1YT5LGoA3wGzHDnd3iHwjO
 4gdcGRWdg56Aw6aUrAjut48dsdl1RCEYQwHHwRitt0YTz7gR0BSr5xIPdYry152f06
 ylhEQDA++7Gfvip0v8egC6pBh4UhG1gfqB+hkdmPfjbP7IhPKZPSOVpqqxr8EiYF4a
 2G+BvPDWXw1w8o1zUan7mG2WduS0qLd7XDjPvZblp2X1IGV7jaih90fUpVVpBqJsjg
 YWiua8GLPjqMw==
Message-ID: <a64c52a2-5019-4b9c-bd55-2dd125492d90@kernel.org>
Date: Wed, 9 Dec 2026 20:21:00 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Pengpeng Hou <hppiscas@163.com>, Jaegeuk Kim <jaegeuk@kernel.org>
References: <179635048007.74470.5060779512776858670@163.com>
Content-Language: en-US
In-Reply-To: <179635048007.74470.5060779512776858670@163.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbGfT-000000000go-3csW
Subject: Re: [f2fs-dev] [PATCH] f2fs: sysfs: use IS_ENABLED(CONFIG_UNICODE)
 for linear_lookup
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Chao Yu via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Chao Yu <chao@kernel.org>
Cc: linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/26 10:14, Pengpeng Hou wrote:
> F2FS provides the casefold linear lookup feature with modular Unicode
> support, but the corresponding sysfs attribute and its table entry are
> guarded by the built-in spelling of CONFIG_UNICODE.
> 
> Use IS_ENABLED at both sites so the advertised feature matches the
> lookup capability.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: 617e0491abe4 ("f2fs: sysfs: export linear_lookup in features directory")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
