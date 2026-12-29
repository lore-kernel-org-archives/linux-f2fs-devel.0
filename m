Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75DE3606A335
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 29 Dec 2026 12:28:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=i3rgTim0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Y8SSzpvU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bKQ20OTV;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQ8fB3zL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7lgkzytEMPeDXDllXCd8EF3eukSwxjMHZA6O6Ok8Rz4=; b=i3rgTim06ehlwG
	b9169rBfYzNu4cSht9SmW1WfME2mLtmMVXYRsHE2R4ohSIWmRB/jHNxEtcOYykmaZtPf7NDssAPgH
	QkP58qn6Ou693vZIETyTxo4j4sSHIAac2nPxekpRvPS7vKEPyNLsyYZD10wuIce8l/ivY4GGR+nrE
	Jco=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xiWJH-000000001kB-2Bot;
	Tue, 29 Dec 2026 12:28:11 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xiWJF-000000001k3-2c6l
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 12:28:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=TwIe4+5nY0yGgLLGwNPhBr07IbFEjueEENb2EanopOI=; b=Y8SSzpvUTWX4Ozn9Wu2MjiXRh6
 KNLO2b21DLR/76WD9xD4qTtKoFsNBW48OPz1T94l1wwAehtaKbnoE9elSRqp9ObiKSGvOLXxxdwmE
 NDarG7cJOqi00xhm0g0EaJoo77gVwr8W/HGrFrNvuLs85mF5ZHFpB7iY6zvZDEfl6wco=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=TwIe4+5nY0yGgLLGwNPhBr07IbFEjueEENb2EanopOI=; b=bKQ20OTVMSsclkdB5kPc6le5Sn
 JwLusd/9onOAi9Q9hPvcbzH1gHuHksFO3fVMZRFoHH66BvTpWnQ5MCE5Tp6HUodS1IZs0siXTGR/N
 +Phhv5qnj+AolSY+qqE6SXoASkcWSSzItWgI8cQO5l19oyCF7GhRGDcp4y5QN4/vQmiY=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xiWJE-000000000uA-10QR
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 12:28:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D9C4D432F1;
 Tue, 29 Dec 2026 12:28:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38ADB1F000D9;
 Tue, 29 Dec 2026 12:28:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798547282;
 bh=TwIe4+5nY0yGgLLGwNPhBr07IbFEjueEENb2EanopOI=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=oQ8fB3zLPsXuNQfiVB6DAnVVLbMfY9iom1K4W1Jx7sa89GM28WMmXL9+3kozUyrd4
 aNWX4v4CNx+TD+xxhEid/ge+H3DSLO/QuHUe8wMYzpBvloztJxVVdmyDtm1HShSofc
 Vr2+tWALQq2QPC9wYJh5g63R7NP8c67Yl7wtiWtBxSBFC64n56H5BA5fH6Pt4Gb+ye
 LGmWkEX9iDN1DVHJUl7Aa2JAbZEj1njBFSJQpZHBKytlpwSQdPOjsE6Lej8Uu1Bspk
 Ck9FiERr8vkfE+AGn7Qb3U1ID3oNFwnFd+g7E+NxZAtrWTr4gz2KMYi4DxYCavBvYS
 Ij1kxCQqtZyeg==
Message-ID: <a73ae0f0-4e67-4ed1-92ee-df751ad5bf35@kernel.org>
Date: Tue, 29 Dec 2026 20:27:58 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Jaegeuk Kim <jaegeuk@kernel.org>
References: <20261217113318.3637829-2-chao@kernel.org>
 <20261229034947.a340107698b1@kernel.org>
Content-Language: en-US
In-Reply-To: <20261229034947.a340107698b1@kernel.org>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xiWJE-000000000uA-10QR
Subject: Re: [f2fs-dev] [PATCH] f2fs: fix to drop stale dentries when
 dirsync checkpoint fails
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
Cc: Hengyu Liang <hengyul@cs.unc.edu>, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/29/26 11:50, Jaegeuk Kim wrote:
> On 12/17, Chao Yu wrote:
>> ...
>> diff --git a/fs/f2fs/namei.c b/fs/f2fs/namei.c
>> ...
>> @@ -624,6 +624,22 @@ static int __do_unlink(struct inode *dir, struct inode *inode,
>> ...
>> + * The VFS takes the error to mean that nothing happened and skips d_move(),
>> + * d_exchange(), d_delete() and S_DEAD, so unhash the dentries that no longer
>> + * match the directory and let the next lookup rebuild them from it.
>> + */
>> +static void f2fs_drop_stale_dentry(struct dentry *dentry, bool removed)
>> +{
>> +	struct inode *inode = d_inode(dentry);
>> +
>> +	/* don't allow new entries in a removed directory, as VFS does */
>> +	if (removed && inode && S_ISDIR(inode->i_mode))
>> +		inode->i_flags |= S_DEAD;
>> +	d_drop(dentry);
> 
> Per Sashiko review, do we need to use d_invalidate()?

Agreed, fixed in v2.

Thanks,


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
