Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65923606A31C
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 30 Nov 2026 09:16:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=eUNzSZGg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=FVY1p/rM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=JLFwkDAX;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QiGmCwqR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sHt5/k3PN+76Q4YvHsIEjDUqCpWJ9VNW4mVKUUa+GsQ=; b=eUNzSZGgAHMvEI
	u1lQfGCu3497SxihQWdx+9Bn1H044awEL5q8K7jT0U3MqxAHz+430fkeGA+WQTyeBTO4eBEWHy/rD
	bZE9n/QtzQCM/1DyjuTvMu09/O+2FAxOx7HoteJetwwCiXVG4JSBFV8om8OKEJebRMm8FrbYxJB7y
	kXg=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xXxV0-000000006Kz-2iGs;
	Mon, 30 Nov 2026 09:16:38 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <asj@kernel.org>) id 1xXxUz-000000006Ks-3A0K
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 09:16:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 References:To:Subject:From:MIME-Version:Date:Message-ID:Sender:Reply-To:Cc:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=xiuZuPIqPHZq///g/KTKO8fO01SUjw5OPtfxQX15Yvg=; b=FVY1p/rMbKr/tTpLJTLMkm/INJ
 EoHcUggZsNckgnkuJ0OB31lkOdhQqcBR0Ac/j9H9Nl+ApZiKEe7Rtw0/3anKyF4j8vgESCtZi53mD
 /LIMrh1khGbeNOqIU45Ozzm3UfCKm2BYoMkIOKFazryuw1s8y8W+0VEqgHCX5+r8coE0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:References:To:Subject:
 From:MIME-Version:Date:Message-ID:Sender:Reply-To:Cc:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=xiuZuPIqPHZq///g/KTKO8fO01SUjw5OPtfxQX15Yvg=; b=JLFwkDAXZhQ8A41JEU5+bY9l+i
 ndnbdky++AunkSw0evRDL1QZ6TNDGJ0o+YZLEh44zwjlbEJ9Vds7rnM0drE1ckth2csAIXhmCOdiA
 COKeXArAYuPoPxRiBQWcB/kQhkIq4eRR5UEigKNhhZcc7AqBvXP7iyUggvXF2qlWKcsk=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xXxUz-000000000Sp-1LW1
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 09:16:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A6B5B61916
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 09:16:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D47E1F000C1;
 Mon, 30 Nov 2026 09:16:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796030191;
 bh=xiuZuPIqPHZq///g/KTKO8fO01SUjw5OPtfxQX15Yvg=;
 h=Date:From:Subject:To:References:In-Reply-To;
 b=QiGmCwqR87zuJ/ks4x36aANYjR56mQb5A88MLm++ViQOfXecgmi50VBJvuFfOnP8G
 karZkLCD8mQP9YWRZFdA/tGHL0E8+pFSxlh6CacDHwurrh7PvY99Aiw98JJDGnjIGK
 cGe+2gDge0cQxFcvrF91Scs3CfMq+1orowkXg0K1vkEhj4G/pOy36be1pIfVKRGBEa
 v209TeIR2LWD+uiVTblNDd7SIEHv4CJH0y3N1HZSIcgUeDtqXEXp9zjmFD2958dJLd
 YdYZsWn7n7XdABe/4mGa6KFxgL6cDECjQnSt+TQ7ug4v/v5Edkii1yF+mcuHXL73zV
 ZRaAfX6ik5GRA==
Message-ID: <47e0880e-d8b6-4831-af8f-3b3a66eac5a1@kernel.org>
Date: Mon, 30 Nov 2026 17:16:28 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: fstests@vger.kernel.org, linux-btrfs@vger.kernel.org,
 linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
References: <cover.1791272793.git.asj@kernel.org>
 <d97b87a346488157df940edbf89c62b71bbd0340.1791272793.git.asj@kernel.org>
 <awR26muFLJ2qF5qN@zlang-mailbox>
Content-Language: en-US
In-Reply-To: <awR26muFLJ2qF5qN@zlang-mailbox>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xXxUz-000000000Sp-1LW1
Subject: Re: [f2fs-dev] [PATCH 02/21] fstests: introduce
 _create_cloned_loop_devs() helper
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Anand Jain via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Anand Jain <asj@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


>> +	temp_dev=("$(_create_loop_device_like_bdev $img_file ${TEST_DEV})")
>              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> You defined this as an array here, but later you treat it as a regular variable.
> If an array isn't needed here, just declare it as a normal variable.

Done, changed temp_dev to a normal variable.





_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
