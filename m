Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94BEC606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 10 Dec 2026 06:59:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=JJXM4k4Q;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=QJMfrSG3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=HQA6Yeph;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oFLlA8Cl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ML1R8rHmkZQ2tQIYlBe97k0ppH99CtAYr1px9AIqsQ8=; b=JJXM4k4Q6vJeom
	jngsaK+/mL7dppUF9vhQaKuO9W6GpoHqnNM0eHJmZ18qbtf/HTQqzvyR/PO02qywx33VX9lMd0WMj
	6e+SXuRcfxrd2TcScV2fxDCsIeglZSwVj9iYeiycbapXu7vlVZB41ve1bU3U99/zJkik5RVVeKhtQ
	NO4=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbY7K-000000004BF-0GRV;
	Thu, 10 Dec 2026 06:59:02 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xbY7F-000000004Az-3Koh
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 06:58:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=h8FgZr3zkZTdJwk+frMRF0janMMg5cGuJrEr1Nzipr4=; b=QJMfrSG3W38HTIb9tuT6PgCHBg
 4NdSS0VoEOVHMu5v8xylr2NN3HBQAcoBoA/1NfNQdQ/oS6cE42ZqoPtcQdugiuXD+2u4Z/uPLvDUn
 99C63ABTdo5YZ+pb5Klhci0muHuBw2En0cHRv/HG4keToGhJz3nCBIeK4FUvW7omD3Cc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=h8FgZr3zkZTdJwk+frMRF0janMMg5cGuJrEr1Nzipr4=; b=HQA6Yeph9uuMX7QzoJHBDzc/Bm
 D/7lJwnVPcT0fPJXYQaTDi/OsnGxNaOSI+ayLF0Ek8FcmqpqibqbZompaXWcBOxVP90lumzkEUMAA
 OblByqWo3cLLYqqFdqR/wpzyjfcqkLyzKTCdMHd994Cr47rYItBT4065ykkD4n0WEb7c=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbY7F-000000002B8-1Iea
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 06:58:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E9079406B8;
 Thu, 10 Dec 2026 06:58:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C82FA1F0092B;
 Thu, 10 Dec 2026 06:58:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796885931;
 bh=h8FgZr3zkZTdJwk+frMRF0janMMg5cGuJrEr1Nzipr4=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=oFLlA8ClTe22Y0+7pPLzTPc7WUBZpVWJU0+GGjodX25Ec0iTPvIMZa1K+Z6vh/wgd
 qcXYXBHNhgZKn3hYyQdwbn7VZShZdGy/3RHz90/xz1J49mq9jh8jNB3d7/ciZl1YEF
 QjOFj2RWNlYadoDmJ6D0CT7SCaKMbTQGdYi2o3XqGheN/YLwKT9sG+KX5/9j8vZ8LV
 tlORFpDtjUbLEzNR84dzf9VVnS5WNlS8uqlKfzO3Yi5bWAo6xjYjgv98ccOa8IJJpX
 Hgw+kVfEqrhdc2Ks4bMEIilR+ogK3DkMhczHyy1kwSA6rQKGdsqqJieD8pN5aqrGT5
 sR8gmESTUXQxA==
Message-ID: <5283d1ea-f87c-48b6-a75f-5748141ac590@kernel.org>
Date: Thu, 10 Dec 2026 14:58:49 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Jiahao Luo <luojiahao.fs@bytedance.com>, Jaegeuk Kim <jaegeuk@kernel.org>
References: <20261024114316.1604043-1-luojiahao.fs@bytedance.com>
Content-Language: en-US
In-Reply-To: <20261024114316.1604043-1-luojiahao.fs@bytedance.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbY7F-000000002B8-1Iea
Subject: Re: [f2fs-dev] [PATCH] f2fs: avoid false corruption report for
 stale file handles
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/24/26 19:43, Jiahao Luo wrote:
> File handles do not pin inodes. Once an unlinked inode loses its last
> reference, F2FS may free its nid and later allocate that nid as a
> non-inode node belonging to another file.
> 
> f2fs_nfs_get_inode() currently uses f2fs_iget(), which requests an inode
> node before it can compare i_generation. If a stale handle's nid now
> identifies a non-inode node, footer validation reports an inconsistent
> node, sets SBI_NEED_FSCK, and records a filesystem error even though the
> filesystem is consistent.
> 
> Add a handle-specific iget path that reads the nid as NODE_TYPE_REGULAR.
> This preserves the generic node footer checks, but allows a valid
> non-inode node to be recognized and returned as -ESTALE without parsing
> it as an inode. Keep the existing strict inode lookup for all internal
> callers. A nid reused as another inode remains subject to the existing
> generation check in f2fs_nfs_get_inode().
> 
> Fixes: e34438c903b6 ("f2fs: fix to do sanity check with node footer and iblocks")
> Cc: stable@vger.kernel.org
> Assisted-by: LLM
> Signed-off-by: Jiahao Luo <luojiahao.fs@bytedance.com>
Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
