Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 721D3606A334
	for <linux-f2fs-devel@archiver.kernel.org>; Wed,  9 Dec 2026 12:31:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=BpWHdBcl;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=jCfwvbWv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=mtWYgV/6;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TCP6iUak
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UhWHdnxzLyivOYsIbOBlw6zWXPk2LRrx2NQz8FYmxBc=; b=BpWHdBclzs17Aa
	C4UjWblwZxP1CaaF0PLexAikwNebyA40is8O9ODpSnbc24zT1UA0vMO3noUpGqzv35PU12vtt+bxZ
	Kp9JFXXje2JYBTIrr6DhzCCmE6Tufrx2j5T5RsNb6L2PDUorrKzu8GAaLmMY/jTYvvqPxojfk7khQ
	zvs=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbGpx-000000002IF-3v9e;
	Wed, 09 Dec 2026 12:31:57 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xbGpx-000000002I8-0749
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 12:31:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=rfVs0CIYWjaqxtbqgi3l5X/BxLRWEp6ASVbOiDjEOaI=; b=jCfwvbWvsq4RGGj7BRsbsSOv4A
 zijfXisngeV/bHPRz5gzNbg0HmN/ux2s4hGLts0m/fW4WUpHkoCAmNuya1grVx9BBq4kBZ9TWykBE
 LgCwx52ghxvTFOvSBx/TymXgWnirMeQDGU885ArrJw9eIJYMGqU1mw9GeuIhPwHZvbuM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=rfVs0CIYWjaqxtbqgi3l5X/BxLRWEp6ASVbOiDjEOaI=; b=mtWYgV/6XFTLqnn9w1f+EYW785
 sY8D5OUxBiydAIrGJhypEQE0Uc6KH/GjAjKZhJryNLoX3C+43ksvVXbUQ3sO19GvndfLwmijSxL/o
 RiN+SJ4OKYSVMQ+vMSlJ/l1wE+R2nAW9IK9wmwvmrmvllLj0JWiLaylx6XfOLHbACLYM=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbGpv-000000002lx-1tTo
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 12:31:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1729D400F9;
 Wed,  9 Dec 2026 12:31:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B49751F00A04;
 Wed,  9 Dec 2026 12:31:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796819510;
 bh=rfVs0CIYWjaqxtbqgi3l5X/BxLRWEp6ASVbOiDjEOaI=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=TCP6iUakd6njBKAQPocQ7XbWw2DysVIG5C7wxqqQA30HvQJ3uIkcuPDcAmLK/4AHU
 uUqml29QPfULIcAaBSy2mlqwKz2N1/SpcodjH8dIrJUzXM55mg6DVDliUZklkqEJRO
 mxqMEowQ5onTmaN6GGEvqJVWrLD7WHngM+ZG6STMVnabbfWgMxOzYAk90vAvC/2UFq
 IdOvhAMxX2jDUCFvEckqHxI6xuWrqT+xGtAL2GrdK6kc+NRv13bgNxgOWi9XHkA8+a
 1TBb1Z+HdZ4uwZMulRbwr5mjjKCWygj8pKlz0rx6xz6eJMcs+edj8/bDjn2jcBj2kE
 1VBZKpHrn69Bg==
Message-ID: <f4806893-383d-4a6c-8ade-3b79d1d3cf84@kernel.org>
Date: Wed, 9 Dec 2026 20:31:47 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Jaegeuk Kim <jaegeuk@kernel.org>, Hungyu Lin <dennylin0707@gmail.com>
References: <20261112214303.16198-1-dennylin0707@gmail.com>
 <20261112214303.16198-5-dennylin0707@gmail.com> <axc0QiaISmHobyh2@google.com>
Content-Language: en-US
In-Reply-To: <axc0QiaISmHobyh2@google.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbGpv-000000002lx-1tTo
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
From: Chao Yu via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Chao Yu <chao@kernel.org>
Cc: linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org,
 daehojeong@google.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 06:33, Jaegeuk Kim wrote:
> On 11/12, Hungyu Lin wrote:
>> F2FS_IOC_IO_PRIO does not check who the caller is, so any user who can
>> open a file, even read-only, can set its write I/O priority hint.
>>
>> Require write permission on the inode.
> 
> This hinting doesn't require write permission?

Is it better to check ownership like fcntl(F_SET_RW_HINT) do?

Thanks,

> 
>>
>> Fixes: 5f95c1812a65 ("f2fs: add ioctl to get IO priority hint")
>> Suggested-by: Chao Yu <chao@kernel.org>
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
>> ---
>>  fs/f2fs/file.c | 3 +++
>>  1 file changed, 3 insertions(+)
>>
>> diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
>> index 9d09ce597f72..e25c7166c367 100644
>> --- a/fs/f2fs/file.c
>> +++ b/fs/f2fs/file.c
>> @@ -3985,6 +3985,9 @@ static int f2fs_ioc_io_prio(struct file *filp, unsigned long arg)
>>  	if (!S_ISREG(inode->i_mode) || level >= F2FS_IOPRIO_MAX)
>>  		return -EINVAL;
>>  
>> +	if (inode_permission(file_mnt_idmap(filp), inode, MAY_WRITE))
>> +		return -EACCES;
>> +
>>  	inode_lock(inode);
>>  	F2FS_I(inode)->ioprio_hint = level;
>>  	inode_unlock(inode);
>> -- 
>> 2.43.0
>>
>>
>>
>> _______________________________________________
>> Linux-f2fs-devel mailing list
>> Linux-f2fs-devel@lists.sourceforge.net
>> https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
