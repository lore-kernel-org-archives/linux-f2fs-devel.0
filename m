Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D7D606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Wed,  9 Dec 2026 12:25:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=dDG2Vwkn;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=L/Bo+hkt;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=dNI/HbVZ;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WfuPzQWX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=u1VvbbPOXtdqtpH+tTgyf++QYnEWBIoIM11jSFyp620=; b=dDG2Vwkn9Jtqe5
	HRXwjOBb8D1/jfJQyngv80QiQXw1P9FXVLE/sldJsH9xOBilhb24QpuYK8s7s77ya0N6pXFn6+h1e
	Stc/Ob6cr4j6fqp1fssN8q+Xyu0UHWtEL3HzBf2/D6Vpiex3l7zeAZHDS0AxoKMEySmlkXjNkEBdH
	oQU=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbGjI-0000000026Z-1tMI;
	Wed, 09 Dec 2026 12:25:04 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xbGj7-0000000025W-2WW8
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 12:24:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=pbt7fJP461lSDHccxGjJ1x5o3HXlEYMUqWuP5e8LELg=; b=L/Bo+hktFAAq0g9PgwDvB1bV2N
 Xeem5rsZPsqtU2zJU1cojElXSL/7ppjkobVVqONSDGn7OGnwy6/IYrw351tusxF3SwkJad0VgoK8p
 WZ6bmMXR4tFzAq+rD+jB2RhKHYZNhMyoB8j9J9SwB+465ofpnf/Lp7IvSvq+/SJIFVZs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=pbt7fJP461lSDHccxGjJ1x5o3HXlEYMUqWuP5e8LELg=; b=dNI/HbVZBcyY4xhsRxfd+DXYYL
 63+OO/EeCJLHFfUjir77c8KkKn6FO9SlKd0Ih2pF70HJLWskaBa1KemZMQ3mQwFJkPC8u4a6l7S4e
 sGalH19FEVCKbbYOiqPSevaaQZ3yXDaIM8aWzKQ46gtZ3pw4x9eIg9x/rqPX5yBvEzYs=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbGj4-000000002dT-3MBA
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 12:24:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2B0076230C;
 Wed,  9 Dec 2026 12:24:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADDB91F0092B;
 Wed,  9 Dec 2026 12:24:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796819084;
 bh=pbt7fJP461lSDHccxGjJ1x5o3HXlEYMUqWuP5e8LELg=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=WfuPzQWXIQaMWE1OmwoMltiQpEDftcxUJPGfDyH+XhRObho3UcgZoRccv/w9Hxgj9
 njyxCSu96r7wt3015blszDlLYLkknSzdxcI06DToAMXqIBBFdSlzpGDJDTYogz17Tv
 mkh47WiiBl0PHgTihydM1GZcOsDSTLcslxKUae6GNeWsbkjzuyJK016ppWKouIPFy4
 hBx793JM4VgN194eNMDCwq596WCNPSsK3s1xA1EPMtCF5C6CtgkXOAZNVag9OTIiV4
 ExUvex/R9HNyISukZDTF4xkXZDnHQxpVBYfzr/Vy7Z0bWC8BbSduEGZBxucLShOjuj
 pwyeKMoXFQJlg==
Message-ID: <2cb8ba69-431f-4751-94c5-f2f5b7f151bb@kernel.org>
Date: Wed, 9 Dec 2026 20:24:41 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Hungyu Lin <dennylin0707@gmail.com>, jaegeuk@kernel.org
References: <20261207235233.26615-1-dennylin0707@gmail.com>
 <20261207235233.26615-2-dennylin0707@gmail.com>
Content-Language: en-US
In-Reply-To: <20261207235233.26615-2-dennylin0707@gmail.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbGj4-000000002dT-3MBA
Subject: Re: [f2fs-dev] [PATCH v3 1/3] f2fs: require write permission for
 F2FS_IOC_SET_PIN_FILE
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
Cc: linux-kernel@vger.kernel.org, daehojeong@google.com,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 07:52, Hungyu Lin wrote:
> F2FS_IOC_SET_PIN_FILE does not check who the caller is. Any user who
> can open a file, even read-only, can:
> 
>  - pin it while it has no data blocks, after which writes that extend
>    the file fail with -EIO;
>  - unpin it, so that garbage collection may move blocks that a user of
>    F2FS_IOC_SET_PIN_FILE expects to stay in place.
> 
> The ioctl checked inode_owner_or_capable() when it was added. Commit
> aff7b628ac2d ("f2fs: set pin_file under CAP_SYS_ADMIN") replaced that
> with a CAP_SYS_ADMIN check, and commit b13bdf03bb80 ("f2fs: allow all
> the users to pin a file") then removed the CAP_SYS_ADMIN check, leaving
> the ioctl without any permission check.
> 
> Require write permission on the inode. Users can still pin files that
> they can write to.
> 
> Fixes: b13bdf03bb80 ("f2fs: allow all the users to pin a file")
> Suggested-by: Chao Yu <chao@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
