Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DA6F606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 16 Dec 2026 03:44:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=KGTiqiN1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=hKePDzq3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=UZeQ2uH2;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o2/h7BFe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/+Glurbdso2eDoHSoFANVeLzbknklXMcKF8Hy3kv9bw=; b=KGTiqiN1b4vHRJ
	TGWjnhzjHQDlhdBysWmoOXXqGfWqHll22apUD/wn493kZSEVCn8X2MrK3gFGla5j9r7ikW7j52uEu
	d1u/ks5YmXPgd9tolFZJ0xX0ZpP4BAmO3X994csY9bPMlv7ETCzbbT4MbtQxQU/C1GbF8AfWC3AOW
	V+0=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xdfwO-000000004W9-2A7B;
	Wed, 16 Dec 2026 03:44:32 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xdfwN-000000004W2-0j7o
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 03:44:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=nJ9isUamEYLEZwJGR4/MBP9zvF1EfY81fWa7VIsLAPA=; b=hKePDzq3TJGWw/maiEr7Y1S+9v
 pJsq0LS1rrAxyq5PtdOAkvy6dvVJaysOoE2vg9tnJBxTmPXSuCzZ6p9ldlzaiT/NnKaoWlOJq7FJF
 cYU6558FgA7DiM/HeJ08VwL3IDr5hgcBI1nr8I3rjEjfzVF4wa76AlqkDy03eceIILac=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=nJ9isUamEYLEZwJGR4/MBP9zvF1EfY81fWa7VIsLAPA=; b=UZeQ2uH2EpoiBjGoMQzK7GzSbM
 NlxrhltuFGIRrNKYvDNpUZdvq4Ee2uWfsGW38keUupzUWGwUXHozZCFqm1ejMUqypLc1r3ecfy3MZ
 wvTDzqRQJnadmXn9ySbiIlcGQIgIuyciHh3jyM2e3qjmLYWmc6UfK8o9+hsf+el15aLY=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdfwL-000000007yC-3Mqu
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 03:44:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 65A6641B02;
 Wed, 16 Dec 2026 03:44:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BDCF1F00936;
 Wed, 16 Dec 2026 03:44:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797392664;
 bh=nJ9isUamEYLEZwJGR4/MBP9zvF1EfY81fWa7VIsLAPA=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=o2/h7BFeCgfSI/vJ2okCq18K1R6/UxUlhhL5WP5uKx7B3IgIVXLo+3QTvSZORQ0vp
 ra6FzeEE1QsBaP89GLkNTe437mOjVXdIWuNQBRgbcvNKq32THwBE89eOaNbec2kf9r
 9m/OR1nBC/OjZB7XQ6s+FImzZ5UVSIB3JhtVYnEyvU1W+icq88qy5ksIAqhfHCTkx+
 IwimuOqWxztK4qODwzPK3ApUSyO7SbcVzcO00kP2GzxXoJIfWDxNcTDXNJGjnKBPb1
 LkcMyOND75VVex545FCAdkAGqvtifjkNOb/EyA+Bu7q9/U46rbJragzwVE1mCmdNLf
 y1wIXweo/K11Q==
Message-ID: <c6dc7b7f-1fb8-4ac7-9685-a8aad6da8440@kernel.org>
Date: Wed, 16 Dec 2026 11:44:21 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Seongjae Jeong <jsjlee1020@gmail.com>, jaegeuk@kernel.org
References: <20261012095130.17231-1-jsjlee1020@gmail.com>
Content-Language: en-US
In-Reply-To: <20261012095130.17231-1-jsjlee1020@gmail.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xdfwL-000000007yC-3Mqu
Subject: Re: [f2fs-dev] [PATCH] f2fs: detach remaining IPU bio on error in
 f2fs_inplace_write_data()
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
Cc: linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/26 17:51, Seongjae Jeong wrote:
> add_bio_entry() adds an IPU bio to bio_list and takes an additional
> reference. However, the drop_bio path in f2fs_inplace_write_data()
> only calls bio_endio() and clears *(fio->bio), without removing
> the bio_entry from bio_list or releasing the additional reference.
> 
> This leaves a completed bio on the bio_list, allowing a later
> submission path to submit it again.
> 
> Add a helper to detach the bio_entry from bio_list and release the
> caller's reference regardless of whether the entry is found.
> Call this helper in the drop_bio path and call bio_endio() only if
> the helper successfully removes the entry. If another path has already
> removed the entry for submission, leave completion to that path.
> 

Cc: stable@vger.kernel.org

> Fixes: 955772787667 ("f2fs: drop inplace IO if fs status is abnormal")
> Signed-off-by: Seongjae Jeong <jsjlee1020@gmail.com>

Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
