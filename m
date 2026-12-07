Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 692BF606A333
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 22:34:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=lN0+4fKL;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=V/TL0K0Y;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Iq7gjnnQ;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ich5k0N+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:MIME-Version:References:
	Message-ID:To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sCGmB4RFqpRAsdKUQv1wUN0fTInoIxbAKFgeKLsETMM=; b=lN0+4fKLEpIliKsklDb+KD/jr/
	bK1scmCj3UTLBAKGbDL7YGAbK+v1dQEMnVL6wYOoKz+/QlzwTRWrPQB3HCkgLD6a1mLrFK2lsdmdC
	1675bpZfO0hR4VkSrgbMBFFxKSlDHgLWnYbsYnnREJlm8UIML9b4c02qHYAcaPPluM58=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xahHf-000000002kY-0Zd6;
	Mon, 07 Dec 2026 22:34:11 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <jaegeuk@kernel.org>) id 1xahHH-000000002jp-0i2u
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 22:33:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=AKvfCByLu371T4Y6wL1dNmkMCdHvmrzvOu4r47IU8rs=; b=V/TL0K0YQDv1F8uhc2TTZQZLfy
 S1NjHlm9lX6OB2jwnO0WAWxXEL6PAUx+M7y01NmomGXc7KTqD4RmcpW3a24KDCpaAeGf0qsKqQ/D+
 fS2m65VjlgURTDIUxBM/svIP+/u6UF/+in++kCjlYgRYOwpofcUjKHqITF/JEAXVvpSg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=AKvfCByLu371T4Y6wL1dNmkMCdHvmrzvOu4r47IU8rs=; b=Iq7gjnnQGSnBLaPTNVjIh5kJzT
 hEZM46m7ISvRQ2mxEzKKSTsBF3HSV2xp0qr6KOydSMR5bypyz2bj4UUI302/MzTS8RDtpK3wbUfx6
 HFUBNzdQXoxq00P5PS/6cLTfOUPZLbHnKdXtG5kzrrGadlEdwnY9xLVbcyQfX9MYWiMs=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xahHF-000000002wX-3IKD
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 22:33:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1D2CA60D68;
 Mon,  7 Dec 2026 22:33:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99D121F00936;
 Mon,  7 Dec 2026 22:33:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796682819;
 bh=AKvfCByLu371T4Y6wL1dNmkMCdHvmrzvOu4r47IU8rs=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=Ich5k0N+hbeU+1wHS1Z5So5EV0nk0QOM1WQKGtci+H3+Vt6lljedvQKiYy6l5GiAx
 X0vTavHeUJIRXz5zjEv8rNa2DdQgIFmZaH0pFuVzUB91ky0cgMn/ylsJ0XJ2jUhklp
 Tv0+6lvZP4/nqSzeUqqB1tOETz02SpHUd1NQQ8LiTq/qt0ne2yNU026g5JmUffv7Rj
 tBqic8/Kj6n7aWqNcxU5H38K0kKhh7rfWl+c8BfT+jkqzjAVyEmnYIhvWBtqMM4Y+U
 pRQzBgENI0vt57v/73g/Sqer/WYhhWgenjFjIrHFKUu/U27SPIBGplEEo/GabIKdKf
 XPuDsGLPzUNMw==
Date: Mon, 7 Dec 2026 22:33:38 +0000
To: Hungyu Lin <dennylin0707@gmail.com>
Message-ID: <axc0QiaISmHobyh2@google.com>
References: <20261112214303.16198-1-dennylin0707@gmail.com>
 <20261112214303.16198-5-dennylin0707@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261112214303.16198-5-dennylin0707@gmail.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xahHF-000000002wX-3IKD
Subject: Re: [f2fs-dev] [PATCH v2 4/4] f2fs: require write permission for
 F2FS_IOC_IO_PRIO
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Jaegeuk Kim via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Jaegeuk Kim <jaegeuk@kernel.org>
Cc: linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org,
 daehojeong@google.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/12, Hungyu Lin wrote:
> F2FS_IOC_IO_PRIO does not check who the caller is, so any user who can
> open a file, even read-only, can set its write I/O priority hint.
> 
> Require write permission on the inode.

This hinting doesn't require write permission?

> 
> Fixes: 5f95c1812a65 ("f2fs: add ioctl to get IO priority hint")
> Suggested-by: Chao Yu <chao@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
> ---
>  fs/f2fs/file.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
> index 9d09ce597f72..e25c7166c367 100644
> --- a/fs/f2fs/file.c
> +++ b/fs/f2fs/file.c
> @@ -3985,6 +3985,9 @@ static int f2fs_ioc_io_prio(struct file *filp, unsigned long arg)
>  	if (!S_ISREG(inode->i_mode) || level >= F2FS_IOPRIO_MAX)
>  		return -EINVAL;
>  
> +	if (inode_permission(file_mnt_idmap(filp), inode, MAY_WRITE))
> +		return -EACCES;
> +
>  	inode_lock(inode);
>  	F2FS_I(inode)->ioprio_hint = level;
>  	inode_unlock(inode);
> -- 
> 2.43.0
> 
> 
> 
> _______________________________________________
> Linux-f2fs-devel mailing list
> Linux-f2fs-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
