Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C953606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 15 Dec 2026 04:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=jjLlForC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=MNKNHwmO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=klBEXWoP;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JC7AeVoW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9Cn7Dfnaws986sSqUckRsuG0RsEOxKOIdOyuMUve5EU=; b=jjLlForCWlhEfc
	chE1WL4mclyMTZp427Qf8YZ/sf/Y0xBucHcJ8omMWPVeZCjrk8Qe6GH5LO8h7fye2uk8B1//KJHbG
	eV/rP8lm42bupLoXO9tkuFzrvL7xhOLMT7DghEeDaR3cbgNYHKTez7//wLoA5PEZTkF6Y7C+ZTLY/
	NPc=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xdKUw-000000001dJ-3keM;
	Tue, 15 Dec 2026 04:50:46 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xdKUe-000000001cx-1hmm
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 04:50:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=d5kGaDBcb5iR5JZA8hy3JBQIJpAaL6wx4IcdFEcTK58=; b=MNKNHwmOF6zroXwvNX6Rz+GwV8
 a526K0FhV90TVOWk+VwGh9VpkmBMkChJzUO2zS9e/oxA4/aJYvnE6dB3vajLpH0OtlB3TI0i5cBzL
 iQ8F+WoKPxWlL032KlnUtGSdjUWZNmyevIUvU+8Y1eephvGFYCXK0i6Wydm4Rnvuexxo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=d5kGaDBcb5iR5JZA8hy3JBQIJpAaL6wx4IcdFEcTK58=; b=klBEXWoPVbNW73Xk+yLMNXIrYP
 /hLegdfw/nmrcRsvjDf21jjuTo7DGN4wg7qgAIVU8lq/yGLeSWpJUwcJEujgLk6sNV2WQmdRrx0jA
 PLIoaN9PndBUOmKVSe5bNFM0x6hwW0hlsgXnDMptvSHVugbNolGjfJBhjHvKdIZAEfZU=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdKUX-000000006DK-1LLl
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 04:50:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A3576611C4;
 Tue, 15 Dec 2026 04:50:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B00A1F00936;
 Tue, 15 Dec 2026 04:50:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797310215;
 bh=d5kGaDBcb5iR5JZA8hy3JBQIJpAaL6wx4IcdFEcTK58=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=JC7AeVoWVOZEpAgRha2SA5q6G6Dj14w+6b0Sqk9UMpvB6KXjoKagbqnwSFOV2gpld
 Gdr2+ibj6Sfw21hoL6cNdFSdXeg0sgvlbEeeKfiNetAmAzRykOyiytZ/yhlogQyOEX
 tYO5VAtgHXziZWsEZhc45UJxZUgALhCQqIJ/EJe8o8R0y2Pry5KkAo4WYDb3lwHvA9
 tdf4RqARK00h9Uesi1klE1l+P8if+CrUd4XvLIbUcj+We3DTrJqKOsRUUEwpnz92po
 9QuKNpefiqcyRXRU9N+4wb7MxVaowMbFpjsR8Vhkar8l8N0dnpfExKbyhmq+FIMD7D
 23NzGbDqZZdqA==
Message-ID: <7c2758e3-1e93-4d75-ba48-e1aef711f055@kernel.org>
Date: Tue, 15 Dec 2026 12:50:12 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: keosung.park@samsung.com, "jaegeuk@kernel.org" <jaegeuk@kernel.org>
References: <CGME20261012070155epcms2p12175ed226bd55689c386338460be6d9d@epcms2p1>
 <20261012070155epcms2p12175ed226bd55689c386338460be6d9d@epcms2p1>
Content-Language: en-US
In-Reply-To: <20261012070155epcms2p12175ed226bd55689c386338460be6d9d@epcms2p1>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdKUX-000000006DK-1LLl
Subject: Re: [f2fs-dev] [PATCH] f2fs: do not discard valid segments with
 discard_unit=section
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
Cc: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "linux-f2fs-devel@lists.sourceforge.net"
 <linux-f2fs-devel@lists.sourceforge.net>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/26 15:01, Keoseong Park wrote:
> With discard_unit=section, f2fs_clear_prefree_segments() widens a run
> of prefree segments to section boundaries, but only LFS mode checks the
> sections for valid blocks afterwards. In adaptive mode with large
> sections the widened range is discarded as it is, including segments
> that are still valid, and their data is lost.
> 
> Check each section whenever the range was widened over large sections.
> 
> Testcase:
> - mkfs.f2fs -f -s 2 /dev/vda
> - mount -o discard,discard_unit=section /dev/vda /mnt/f2fs
> - for i in 0 1 2 3 4 5; do
>       dd if=/dev/urandom of=/mnt/f2fs/k$i bs=2M count=1 conv=fsync; done
> - rm /mnt/f2fs/k0 /mnt/f2fs/k2 /mnt/f2fs/k4; sync
> - umount /mnt/f2fs
> - mount -o discard,discard_unit=section /dev/vda /mnt/f2fs
> 
> Before, k1, k3 and k5 are lost after the remount, or the umount hits
> the f2fs_bug_on() in __check_sit_bitmap() with CONFIG_F2FS_CHECK_FS.
> After, they are intact.
> 

Cc: stable@vger.kernel.org

> Fixes: 4f993264fe29 ("f2fs: introduce discard_unit mount option")
> Signed-off-by: Keoseong Park <keosung.park@samsung.com>

Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
