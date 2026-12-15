Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E42D7606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 15 Dec 2026 17:00:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=UY0ymWvw;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=h3NOJy6H;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=PeaZADfK;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IiGz6vv7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Date:Message-Id:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jftM3cyqYMXxvDIliQOjQTBX7Rrb+Rb86nTuKil0tiM=; b=UY0ymWvwhUL/fC
	2FPQTrq2LhQg6CHL0kw8R8KMJUPThunm5Q1sN+0A6DMvjM0iYySsx/yCFSMll+IO1zEkd1iuh/oIs
	vYuKbQPAu7CbpeR24m2pZDkZCVJkhuoYDsAkbKVRggyopky1zXVj7Yyt63Nez7NpcFcWiKd495WvZ
	y5g=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xdVtA-000000001G2-2iuQ;
	Tue, 15 Dec 2026 17:00:32 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xdVt7-000000001Fs-32at
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 17:00:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:
 Subject:Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Ib7fZ5tVSMpXtuzsT40W1ovzEC+0XQr/MJb9HIPvgGs=; b=h3NOJy6HEuCCLhwdtLptOEyG1n
 1YmeGjlVTx7tYouypUS0IBEAqduc85F3OCJhEBca0guECgo5NtDidAuTxPMIch1ve92vd7ZkzdBi+
 PEcHWmaMjpYEDB+HugNdvkP8+CRTi+dpRSty1rn8X449Bi/K6NeC74nlA29DY9bU4SGY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Cc:To:In-Reply-To:References:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Ib7fZ5tVSMpXtuzsT40W1ovzEC+0XQr/MJb9HIPvgGs=; b=PeaZADfK7bqJ3xCb+8slpRDopo
 GTU4NIU3nP0jsn1gLKDX00jO19d0vzo/MByrTtgauFzro04thzJOlAk/xiW4pyAlOE/VJ/crFL5/l
 TG9VYT/BPIaDrTBv8LR9Tif1vKl2JGuM2KLRilRinmFNC3SDvTyc5PD4rJvZeTswgZsA=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdVt6-000000004QD-1QEs
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 17:00:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0B5B945744;
 Tue, 15 Dec 2026 17:00:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEC141F00936;
 Tue, 15 Dec 2026 17:00:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797354022;
 bh=Ib7fZ5tVSMpXtuzsT40W1ovzEC+0XQr/MJb9HIPvgGs=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=IiGz6vv7yqkK8aP9Tsk3friRI3g6ch509Liv6hhNIQx5ly84bpA/hQgSfhELj7QpC
 +gk74NSq3CbZ023czQSc58YjEFrwJojDp4tSYSpbsc2p2QeLgRrfuxLOrRRxmYFmBr
 n4FhLtMmdwwBAYE3fgIEOVf+0mGtMwwWD8gAYkuJvzCp74PuKRR45QD5Dzmvs3icjJ
 iYH+4q71ikfWS4SFz4QcNafn7wFYdAI2lXls5gUY0A626spWkgg74nsta+zlITPUN2
 On27d5qfsNxc2qGI9+HK3FeYK6aSNPTu16YNa85tVWWWlVlb/0HBR87GeylxRpxzhH
 fGdXyCsg07xWw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 D3B2C392ED01; Tue, 15 Dec 2026 17:00:22 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179735402139.545658.7476726732711275573.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 17:00:21 +0000
References: <20261117063959.2925223-1-zhanxusheng1024@gmail.com>
In-Reply-To: <20261117063959.2925223-1-zhanxusheng1024@gmail.com>
To: Zhan Xusheng <zhanxusheng1024@gmail.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xdVt6-000000004QD-1QEs
Subject: Re: [f2fs-dev] [PATCH v2] f2fs: fold casefolded names of
 F2FS_NAME_LEN bytes or more
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: patchwork-bot+f2fs--- via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: patchwork-bot+f2fs@kernel.org
Cc: zhanxusheng@xiaomi.com, andrealmeid@igalia.com,
 linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 ebiggers@kernel.org, krisman@kernel.org, jaegeuk@kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGVsbG86CgpUaGlzIHBhdGNoIHdhcyBhcHBsaWVkIHRvIGphZWdldWsvZjJmcy5naXQgKGRldikK
YnkgSmFlZ2V1ayBLaW0gPGphZWdldWtAa2VybmVsLm9yZz46CgpPbiBUdWUsIDE3IE5vdiAyMDI2
IDE0OjM5OjU5ICswODAwIHlvdSB3cm90ZToKPiBGcm9tOiBaaGFuIFh1c2hlbmcgPHpoYW54dXNo
ZW5nQHhpYW9taS5jb20+Cj4gCj4gZjJmc19pbml0X2Nhc2Vmb2xkZWRfbmFtZSgpIGZvbGRzIGlu
dG8gYW4gRjJGU19OQU1FX0xFTiBieXRlIGJ1ZmZlciwKPiBidXQgdXRmOF9jYXNlZm9sZCgpIGFs
c28gd3JpdGVzIGEgdGVybWluYXRpbmcgTlVMLCBhbmQgY2Fub25pY2FsCj4gZGVjb21wb3NpdGlv
biBjYW4gbWFrZSBhIG5hbWUgdXAgdG8gdGhyZWUgdGltZXMgbG9uZ2VyLiAgQSBuYW1lIHRoYXQK
PiBmb2xkcyB0byBGMkZTX05BTUVfTEVOIGJ5dGVzIG9yIG1vcmUgaXMgdGhlcmVmb3JlIG5vdCBm
b2xkZWQsIGFuZCBpcwo+IGhhc2hlZCBhbmQgY29tcGFyZWQgYXMgZ2l2ZW4uICBJbiBhIGNhc2Vm
b2xkZWQgZGlyZWN0b3J5LCBjcmVhdGluZwo+ICdBJyB4IDI1NSBmYWlscyB3aXRoIEVJTlZBTCB1
bmRlciB1dGY4OnN0cmljdC4gIFdpdGhvdXQgc3RyaWN0LCBhZnRlcgo+IGNyZWF0aW5nICdBJyB4
IDI1NSwgc3RhdCBvZiAnYScgeCAyNTUgcmV0dXJucyBFTk9FTlQgYW5kIGNyZWF0aW5nIGl0Cj4g
YWRkcyBhIHNlY29uZCBlbnRyeSwgYW5kICfDhScgeCAxMjcgKDI1NCBieXRlcykgY2Fubm90IGJl
IGZvdW5kIGFzCj4gJ8OlJyB4IDEyNy4KPiAKPiBbLi4uXQoKSGVyZSBpcyB0aGUgc3VtbWFyeSB3
aXRoIGxpbmtzOgogIC0gW2YyZnMtZGV2LHYyXSBmMmZzOiBmb2xkIGNhc2Vmb2xkZWQgbmFtZXMg
b2YgRjJGU19OQU1FX0xFTiBieXRlcyBvciBtb3JlCiAgICBodHRwczovL2dpdC5rZXJuZWwub3Jn
L2phZWdldWsvZjJmcy9jLzllMDg5YTk3ZmYzNQoKWW91IGFyZSBhd2Vzb21lLCB0aGFuayB5b3Uh
Ci0tIApEZWV0LWRvb3QtZG90LCBJIGFtIGEgYm90LgpodHRwczovL2tvcmcuZG9jcy5rZXJuZWwu
b3JnL3BhdGNod29yay9wd2JvdC5odG1sCgoKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpMaW51eC1mMmZzLWRldmVsIG1haWxpbmcgbGlzdApMaW51eC1m
MmZzLWRldmVsQGxpc3RzLnNvdXJjZWZvcmdlLm5ldApodHRwczovL2xpc3RzLnNvdXJjZWZvcmdl
Lm5ldC9saXN0cy9saXN0aW5mby9saW51eC1mMmZzLWRldmVsCg==
