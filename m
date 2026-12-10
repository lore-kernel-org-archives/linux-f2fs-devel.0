Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C429606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 10 Dec 2026 09:06:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=LkQb0N7K;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=NRoTtQCk;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=KGtxUO2q;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dT74I04U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OTE1/IQV9/sSUhDqnDMyw246r4fcbQWkx3RIOPVMoC4=; b=LkQb0N7KMdXF9b
	Z2NkRhr36oZhJRJJ/7DbyzYXKWockwDxsfwysKBQ9OadW0uj2Il09R+rD7AjSduwZ1z1SOzE3T3KT
	mILjKlZUwVNkjkqIwELrWTNVDRrkUTPVEFAzLJB1Dri9xOXIyOe3gOyGSlTQmyiG1i2otNFeYRemX
	Q9Q=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xba6T-00000000464-1aJq;
	Thu, 10 Dec 2026 09:06:17 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xba5x-0000000044p-2lC8
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 09:05:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=iAvGInh8FhMPmauz7EDrt6MH0MKJ+nyJW3b5KuBn2GQ=; b=NRoTtQCk1BlP7LjULhlWE2kUTJ
 mL7DThE0/h0no4eyXLN562Ugwh6i4N5vUfaLb0sHMJw4lYT7U6iKRvneSVvq5rwMcq+isA8TryTsd
 rjTcO9PRglT2HHM5QD18KJ9PlIyGGrQFVUyM07XfdqZ62dGiUuko7yfFScM0zr34Qvho=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=iAvGInh8FhMPmauz7EDrt6MH0MKJ+nyJW3b5KuBn2GQ=; b=KGtxUO2qwiPU6b8f6XiC0A66C6
 UkMEEoOipfPSSVsXUyZNQ+cTgSDX4NoWgS6A8bVqsSSqpigr9sZm/kSz1/XYnJLTikqncYbsdDoK0
 6Pe3pglF/bOmdFw1HtNkWDL1mmH81Pg2X4d17uf6a2/PaAQTsOVPsuyuu2sCRlFM4p9g=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xba5w-000000008J8-0zd3
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 09:05:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8BA9662395;
 Thu, 10 Dec 2026 09:05:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 639E41F00936;
 Thu, 10 Dec 2026 09:05:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796893538;
 bh=iAvGInh8FhMPmauz7EDrt6MH0MKJ+nyJW3b5KuBn2GQ=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=dT74I04Ua0YnXm2R/+yLffPAodXJ4pP7U2uQLKgAiPtGggo4VvAGPFDFe+DkHb9JU
 lfe/cs5dhlN/nsY0vc/dhm372+mqLfmyLrNdhAGr8LeyPssT1ykOqofpM6jJj+hLL5
 zL5o+Es7B/fIdZCCFVVAyiiWV08oN8i734/k8FcSXmr/h2z7uLjLn3CcVIo3evQ3bs
 +CNFcWtro/RufVqnszColQWB35++0oSfdixjy5/t8h+qhYY93mhuV2QdlDD4X70GDc
 fAryAYnIxFFuL+kIyxro2JcUcwdB+bnS/zTA66P7hfVFazXFYHR/V2WC2MqYi8I+yO
 YaxhLn4MbKR8A==
Message-ID: <75dbdf08-3e62-45e0-9905-ea0e1cd030a9@kernel.org>
Date: Thu, 10 Dec 2026 17:05:34 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Jeuk Kim <jeuk20.kim@gmail.com>, Jaegeuk Kim <jaegeuk@kernel.org>
References: <20260828072017.44569-1-jeuk20.kim@samsung.com>
 <20260828072017.44569-2-jeuk20.kim@samsung.com>
Content-Language: en-US
In-Reply-To: <20260828072017.44569-2-jeuk20.kim@samsung.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xba5w-000000008J8-0zd3
Subject: Re: [f2fs-dev] [PATCH 1/3] f2fs: set FI_UPDATE_WRITE for in-place
 direct writes to pinned files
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
Cc: linux-kernel@vger.kernel.org, Yohan Joung <jyh429@gmail.com>,
 linux-f2fs-devel@lists.sourceforge.net, Jeuk Kim <jeuk20.kim@samsung.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 8/28/26 15:20, Jeuk Kim wrote:
> f2fs_dio_write_iter() does not set FI_UPDATE_WRITE when do_opu is true,
> assuming that the write landed on a newly allocated block. That assumption
> does not hold for pinned files. They are updated in place even in LFS mode.
> 
> Without FI_UPDATE_WRITE and with no appended data, fdatasync() can return
> without issuing a device cache flush, leaving an in-place direct overwrite
> in a volatile write cache.
> 
> Make do_opu false for pinned files so that FI_UPDATE_WRITE is set and the
> flush takes place.
> 
> This can occur on zoned devices, which force LFS mode but allow direct I/O
> to pinned files, and on conventional devices when a file is pinned before
> the filesystem is remounted with mode=lfs.
> 

Fixes: 48d180e2bf5a ("f2fs: zone: fix to don't trigger OPU on pinfile for direct IO")
Cc: stable@vger.kernel.org

> Signed-off-by: Jeuk Kim <jeuk20.kim@samsung.com>


Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
