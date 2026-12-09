Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E105606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Wed,  9 Dec 2026 12:17:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Tlp+Xcou;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=fWUfqMmA;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=j1d2ZRry;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EsLtBR4U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cIzmCi9eVtNELe/oYFGttprxMK2dB033qCTL+CDbuT4=; b=Tlp+XcouLnmgZI
	Sxd6W5aKnbjF+sCJtw6HcrryLI3wv9gyF8SeiLMrD4Lu/oXSY8Af4Ee/aP0bC+YmA3A9WlrdoVbxu
	j8foBegcR+fcVG9grXi1HMIHjIljdtDSTwnPKxceETatDU9mu/n/G1kY6Y3Y6gdtEjlMSHbbn5epd
	b7I=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbGbk-000000006TM-2ySU;
	Wed, 09 Dec 2026 12:17:16 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xbGbj-000000006TG-32PE
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 12:17:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=TatCLH7h3TlnRLruJULuTK0oy/y/ne1iXNakMjLAAVQ=; b=fWUfqMmAjkxKn85o9gi7f+VQa6
 DSuUD6tDHEsAX09Nyj0TB1Vn1NvUFEU9WW8Rs1O43LmWzGSeq33Iv8DRtNK1rh/66G2z1Z6As/s0T
 bVI59JhwQE8iDRdrA1K5l3uqGqf9qWE8c2aXYhY4JOK8o1zMeZWjnlG7q8M0dVxRPJ6U=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=TatCLH7h3TlnRLruJULuTK0oy/y/ne1iXNakMjLAAVQ=; b=j1d2ZRry99X21tyMYBQxr62nfw
 BrixJVfa4QtjXW5AlYUPDc5ERsyzhuVpdp+x1iwawjdTk/N+vKwegjeM15P+KYe0c/xAZoTu0B059
 KgMhObis516CfpEPs3xVdwBc7yb4CYrJWFw5CcbA2nbfcaqU+VbWaYSk/pws9bjDIPeI=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbGbh-000000002RA-0SKx
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 12:17:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7728160F85;
 Wed,  9 Dec 2026 12:17:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 219531F00936;
 Wed,  9 Dec 2026 12:17:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796818627;
 bh=TatCLH7h3TlnRLruJULuTK0oy/y/ne1iXNakMjLAAVQ=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=EsLtBR4UCR+Zioyn544YRSZsC/tP+7YqEKv89UvJuq5/tLwFRNifTJPVIpfB6J3Ct
 3O5OX7pC2rD43uKYh0si7wuo2WJuNgA/h3Z6O5wFTQkFEFLEu5CRDJAYUxutrk8q06
 yEDtWfK76ws2ettxeW9qbADVAGN1HnBKWCnIakUnwuRaLf1rCfMuTRfJU73Rf6nnSf
 eWUg1rYa7tsVVzYQNWhI+RnOosYL+ocqgLiBio047Da/YSnmViq3oX56P0Ij6FgylQ
 HOfEDBXb4wt8yApU7hrlxt+7miKUTHXoZ/528bVv90AL/bOFs8fOzKJwvevcxnV1tr
 0ytQzwMWkQ0qA==
Message-ID: <9da637cf-05c1-4c35-937f-8ae5118c190b@kernel.org>
Date: Wed, 9 Dec 2026 20:17:04 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Seongjae Jeong <jsjlee1020@gmail.com>, jaegeuk@kernel.org
References: <20261115093413.118399-1-jsjlee1020@gmail.com>
Content-Language: en-US
In-Reply-To: <20261115093413.118399-1-jsjlee1020@gmail.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbGbh-000000002RA-0SKx
Subject: Re: [f2fs-dev] [PATCH] f2fs: fix to use atomic write for strict
 fsync on the inode update path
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
Cc: stable@kernel.org, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/15/26 17:34, Seongjae Jeong wrote:
> In strict fsync mode, f2fs_do_sync_file() uses atomic node writes
> for OPU to preserve ordering between data and node writes and
> prevent data corruption after a sudden power loss.
> 
> When an inode update is needed, f2fs_do_sync_file() calls
> f2fs_write_inode() and jumps to go_write, bypassing the check that
> sets atomic. This can lead to non-atomic node writes even after an OPU
> in strict fsync mode.
> 
> Move the OPU and strict fsync checks before the inode update branch
> so that atomic mode is enabled before the jump to go_write.
> 
> Cc: stable@kernel.org
> Fixes: 278799151646 ("f2fs: fix to force keeping write barrier for strict fsync mode")
> Signed-off-by: Seongjae Jeong <jsjlee1020@gmail.com>
Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
