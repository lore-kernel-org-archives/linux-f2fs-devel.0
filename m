Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08CF0606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Tue,  8 Dec 2026 02:53:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=LxtlnzCv;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=U6E+0JZE;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=es9KuSsA;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QslbSOXK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:To:Message-ID:Date:From:In-Reply-To:References:MIME-Version:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=cpz1aZ4zLZzrPjBSgXh3IMmGfEi5NWRam9i5dGa+W38=; b=LxtlnzCvpTbAn3WYndjUhauH02
	AYMvWbGhB3vM6UzXLoeLVEyMPYhPHDvw26VIIO8URBovnTQyMgJZ7WH6TWQwZRuOBYHnCoNhU3egq
	dgyca+f3F4YUk3pZxqPBzTv+/8cCK44cBcdyKU9E4g7xGws18RuHsTg8FUemzQYHeQIk=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xalKi-000000000Pm-299N;
	Tue, 08 Dec 2026 02:53:36 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <niuzhiguo84@gmail.com>) id 1xalKg-000000000PJ-2CCz
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 02:53:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:Cc:To:
 Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PxfXmLJ7qGMfv7RpzfzC19Q8U7asBL/zxasb1X+XUGk=; b=U6E+0JZE2NROGD3jBcztHd78Q8
 A2sI8D8M5jMSqnTOPf/guKY6KoM66MGG/rNZ5loIM7qHASCbzo9599Dr7QZNoir6ljEf2wHGzw39W
 MBBaa4ZOPCMkgEXznpGUABhP35m8cI1M3jtJmFFLi718v8uXGuzOE81+NMGM683XEY6A=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From
 :In-Reply-To:References:MIME-Version:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PxfXmLJ7qGMfv7RpzfzC19Q8U7asBL/zxasb1X+XUGk=; b=es9KuSsA+9DgQ4LUUlbk1IfUtY
 iGi5NvQM2NZ7bmQQKnawlILzL0V5SZYX0gKPIFSrobJMyEcsQRjlRldNCqQrDAPEIVyTvAnpkSgLk
 yRRjwXm031E+vcQJ0IEE67GtDcAANRC8nd663d/jQ22EZ1xoJSMPOyNmhIN8G+3FOqQk=;
Received: from mail-wm1-f41.google.com ([209.85.128.41])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xalKf-000000004b0-386f
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 02:53:34 +0000
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bb5e3cbf45so3486675e9.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 07 Dec 2026 18:53:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796698407; cv=none;
 d=google.com; s=arc-20260327;
 b=NasNcE+cpu6Rc9d2PgVJqoB+EgSAVIP3XH3/aimqi53So8T6m7P7cZpMiJ2pqEbnS2
 sk5KebGphmf5vDIpHcfdTyr/UASH5OrhkbmvnER3+dzdkEkpcgOzX8m9+znpZIoMa+UU
 +zSYFWPDUlnczXBMfbQHeFtoAoOEQiZOvDeT0d4HFmPwBzDmGr28+KhQ0Tzc3/7YpjQJ
 UKMuZwTbVdHkXqwhylbZKD6feV8Sn//TYbIAIHpcTjog3X0K5Lh40Xnp1bwmrXT8X3TR
 NJGzUYfAa+g3Cqrkl9t5okPvNZLVQ8FRw2pNjWiVkr30nfeZK9swPMdlamy2SIiCtDqQ
 2YYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=PxfXmLJ7qGMfv7RpzfzC19Q8U7asBL/zxasb1X+XUGk=;
 fh=AeqRAnrNiABsIXf0JBG0pPKkjrMCvb4OooAvahdtaG8=;
 b=kLJ4dfv1GGt1eXhAkrW/tMcpeZbA4HZc5/8PdxeDdZBcWILK2jZHnBgXxH5fZrAhwG
 cnKNgaLC+JvjbUu9H8xwPsD+D27b3/EnO6i+2b0UQc0/+WN2pQXxZ1QX9YoiJ1XKKGed
 FXfvnwRVtI0aH84EajSwzhkV/8yTw/Iz+BzUOlqOdDIzXoMcdQhWSUKeBGI0if+nJZmL
 EdIw10F/fUtLPpbUhVjbow5kwjCe5WYPZtz6cRFfWwz5oD039tQXKyc/hZ1psgrR/GJe
 JErUopoI6Vy1kjDfJU59FnfwcqFy8yRCsk8sGZj4qBZI/uCb6u6/AW+3ifU+CyD1m/TT
 /lQg==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796698407; x=1797303207; darn=lists.sourceforge.net;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=PxfXmLJ7qGMfv7RpzfzC19Q8U7asBL/zxasb1X+XUGk=;
 b=QslbSOXKtqr7WD4niGSuu0iVPKHZFHxEDhFd72CCPSIdyeJi0Yh298dxImTU6ER0qM
 HHugtCOqKmlSsOcv/VqDIp2QQiXWSuhMQouw83F74MMrqTSHkJgGuLTLHgAHNRU9IuFB
 7TZh4trcpjJLyG8DNcXqKq5eD9TYa0r1D0QqPYaCEzp2WSkRKynklUpkwwPOHtRj0qWE
 3Wt7rlrNFdpLXwRVAgDP+N1h+5ndntWGqexK4Jz7SQ70uOZ28Pzw7v7H6O/8gdDz8LR2
 I//Dk14qfSyMj5RnuDC8MyMESPsdi5zlvV7cNasaknyXaFDt8wTcPa6JbBfmA33tbbfY
 jF1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796698407; x=1797303207;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=PxfXmLJ7qGMfv7RpzfzC19Q8U7asBL/zxasb1X+XUGk=;
 b=nwUJT412WWGmRNxGH62iK1wzCy6rJu+ZWTbUqFQqxl4+LKEeq0CWF51u5d7jNEdq/G
 Jy8gKZ9JPjrxl6lmt2S8noUpOgoDj6ljv075ZWXYdWKlI7EYlU0yzPvw+CAuFc55Rxwi
 FvhoN2ZXhgz8gBm+uE22TBpeC/OvAbfiR4nCygMxuPAjmNzD0QEqzVemAgyJAiYAXdGN
 e96+uuFdyUCptikde73DcH+I5riNcdEIMEIVYPC7xupJmfMC4hsLi/XedXch5kaf1qVw
 VDxMzM4sD8oii/qg7lu89NalM6EEa6pvJHNbrkslXHxMWeZY/i+Zkr6FHdjb+IHxVODH
 EtWw==
X-Forwarded-Encrypted: i=1;
 AL+hErEq4yAsuXdTCqSmtQi6NMwTc4kxHEhlZmv2yLYXYUYe3jRURtQMuefRHyiogYz5Ii/QgCG6DEyywdZurx1n+cQl@lists.sourceforge.net
X-Gm-Message-State: APuU4Z++6M0DjMWomp5k6LVSNUcbqxfQh3rjuOmz1IVVB/PnFEcxvKSC
 AiT+p+xe1xuMNb4ENAEP6dIbteV2qMNVofzQKqH6ykn1EpG8TOlv739yWBaVObvYXaSW2NDkN+P
 v6NQrhFMaomsagOxR3aQK8hdpcoEIMDUrdrIF
X-Gm-Gg: AZFdTZeFk2kOtpFBt0YwdoQuOGTU5Ai+tHSb22epwmRcSmFXv2P5wra+CUPUhfeLmdU
 K4EdNe+2RfOGISiFnOdcQDnHX6dKaaIZJVh7bTGffDZtMtEjzCYb8BP04p2XEk9xJL2M23T9IAq
 GHN3bIWLJjBXfgueeAsiQbQsMfl/71Lny2HHoU0S5CSRcGVE/T1pYCHNgNtkLXFGtPuW4/zZEhP
 Gbnv5VM7VtGh167hi9cmRllrWg9+J+AQUj2eE/avMafvuOkK/fNAvz9JZp3KgrKP/VB+eeLdT+B
 3PdqFSCPcuZMTmyP4PUs5zpPLpeSfIKDrZ4NI/mQoqiSIUpkc6fxcPuAaYMS3xaWoC+ws7Pn8rU
 7BT/Xuk9lS+Nhp47fbjPRjRVarJQijPZgnceymw==
X-Received: by 2002:a05:600c:6c05:b0:4bb:b39d:d447 with SMTP id
 5b1f17b1804b1-4bbf10a4ec3mr130134915e9.1.1796698406983; Mon, 07 Dec 2026
 18:53:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207111801.3397360-6-chao@kernel.org>
In-Reply-To: <20261207111801.3397360-6-chao@kernel.org>
From: Zhiguo Niu <niuzhiguo84@gmail.com>
Date: Tue, 8 Dec 2026 10:52:50 +0800
X-Gm-Features: Aa3M54oKQYphvEGSGNruoJrERznYBiHamTylMlaHuXqiNhLwmrmmb4QF9T0sarE
Message-ID: <CAHJ8P3+Wqc8YRQuuk=mKePg=kqWLSMR32n9XvfpKSOxh+TsouQ@mail.gmail.com>
To: Chao Yu <chao@kernel.org>
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xalKf-000000004b0-386f
Subject: Re: [f2fs-dev] [PATCH 1/5] f2fs: fix to zero post-EOF data on disk
 in zero_range
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: jaegeuk@kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Q2hhbyBZdSB2aWEgTGludXgtZjJmcy1kZXZlbCA8bGludXgtZjJmcy1kZXZlbEBsaXN0cy5zb3Vy
Y2Vmb3JnZS5uZXQ+CuS6jjIwMjblubQxMuaciDfml6XlkajkuIAgMTk6MTjlhpnpgZPvvJoKPgo+
IEZyb206IENoYW8gWXUgPGNoYW9Aa2VybmVsLm9yZz4KPgo+IENvbW1pdCBmZGEwYzBkY2VmYzIg
KCJmMmZzOiBkbyBmMmZzX3plcm9fcG9zdF9lb2ZfcGFnZSBmb3IgYWxsIHRoZSB0aW1lIikKPiB6
ZXJvcyBhbmQgd3JpdGVzIGJhY2sgcG9zdC1FT0YgZGF0YSBvZiB0aGUgbGFzdCBwYWdlIHdoZW4g
ZXh0ZW5kaW5nIGlfc2l6ZQo+IHZpYSB0cnVuY2F0ZSwgZmFsbG9jYXRlIGFuZCB3cml0ZSwgaG93
ZXZlciwgZjJmc196ZXJvX3JhbmdlKCkgdy9vCj4gRkFMTE9DX0ZMX0tFRVBfU0laRSBzdGlsbCBj
YWxscyBmMmZzX3plcm9fcG9zdF9lb2ZfcGFnZSgpIHcvCj4gd3JpdGViYWNrPWZhbHNlLCBzbyBp
dCBvbmx5IHplcm9zIGNhY2hlZCBwYWdlLCB0aGVuIGl0IHplcm9zCj4gW29mZnNldCwgb2Zmc2V0
ICsgbGVuKSBhbmQgZXh0ZW5kcyBpX3NpemUsIGJ1dCBbaV9zaXplLCBvZmZzZXQpIGluIHRoZQo+
IGxhc3QgYmxvY2sgd2FzIG5ldmVyIHplcm9lZCBvbiBkaXNrLgo+Cj4gU28gc3RhbGUgZGF0YSBp
biB0aGUgbGFzdCBibG9jayBjYW4gYmUgZXhwb3NlZCBhZnRlciBpX3NpemUgaXMgZXh0ZW5kZWQs
Cj4gZS5nLjoKPgo+IDEuIHdyaXRlIDQwOTYgYnl0ZXMgdG8gZmlsZSB3LyAweDVhOyBmc3luYwo+
IDIuIHRydW5jYXRlIHRvIDQwODAgLT4gdGFpbCBvZiB0aGUgbGFzdCBwYWdlIGlzIHplcm9lZCBv
bmx5IGluIHBhZ2VjYWNoZQo+IDMuIGNoZWNrcG9pbnQgKGlfc2l6ZT00MDgwIHBlcnNpc3RlZCk7
IHBvd2VyIGN1dCBiZWZvcmUgZGF0YSB3cml0ZWJhY2sKPiA0LiBhZnRlciBQT1I6IGZhbGxvY2F0
ZSAteiA0MDk2IDQwOTYsIG9yIGZhbGxvY2F0ZSAteiA0MDg4IDQwOTYKPiA1LiBbNDA4MCw0MDk2
KSBvciBbNDA4MCw0MDg4KSBleHBvc2VzIG9sZCBkYXRhCj4KPiBMZXQncyBjYWxsIGYyZnNfemVy
b19wb3N0X2VvZl9wYWdlKCkgdy8gd3JpdGViYWNrPXRydWUgaW4KPiBmMmZzX3plcm9fcmFuZ2Uo
KSBpZiBpX3NpemUgd2lsbCBiZSBleHRlbmRlZCB0byBmaXggdGhpcyBpc3N1ZS4KPgo+IE5vdGUg
dGhhdCBldmVuIGlmIHRydW5jYXRpb24gemVyb2VzIHBvc3QtRU9GIGRhdGEgb24gZGlzayB3aGVu
IHNocmlua2luZwo+IGlfc2l6ZSwgc3RhbGUgcG9zdC1FT0YgZGF0YSBtYXkgc3RpbGwgZXhpc3Qg
b24gZGlzaywgZS5nLiBpdCB3YXMgbGVmdCBieQo+IGFuIG9sZCBrZXJuZWwsIHNvIGl0IHN0aWxs
IG5lZWRzIHRvIGJlIHplcm9lZCB3aGVuIGV4dGVuZGluZyBpX3NpemUuCj4KPiBDYzogc3RhYmxl
QHZnZXIua2VybmVsLm9yZwo+IEZpeGVzOiA1ZWNlZDg3YjdkMTkgKCJmMmZzOiBmaXggdG8gemVy
byBwb3N0LUVPRiBkYXRhIHdoZW4gZXh0ZW5kaW5nIGZpbGUgc2l6ZSIpCj4gU2lnbmVkLW9mZi1i
eTogQ2hhbyBZdSA8Y2hhb0BrZXJuZWwub3JnPgoKUmV2aWV3ZWQtYnk6IFpoaWd1byBOaXUgPHpo
aWd1by5uaXVAdW5pc29jLmNvbT4KdGhhbmtzIQo+IC0tLQo+ICBmcy9mMmZzL2ZpbGUuYyB8IDgg
KysrKysrKy0KPiAgMSBmaWxlIGNoYW5nZWQsIDcgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigt
KQo+Cj4gZGlmZiAtLWdpdCBhL2ZzL2YyZnMvZmlsZS5jIGIvZnMvZjJmcy9maWxlLmMKPiBpbmRl
eCBmY2YzMjZlM2QxOWIuLmNmZDVmZmJmYzMyNCAxMDA2NDQKPiAtLS0gYS9mcy9mMmZzL2ZpbGUu
Ywo+ICsrKyBiL2ZzL2YyZnMvZmlsZS5jCj4gQEAgLTE5NzEsNyArMTk3MSwxMyBAQCBzdGF0aWMg
aW50IGYyZnNfemVyb19yYW5nZShzdHJ1Y3QgaW5vZGUgKmlub2RlLCBsb2ZmX3Qgb2Zmc2V0LCBs
b2ZmX3QgbGVuLAo+ICAgICAgICAgaWYgKHJldCkKPiAgICAgICAgICAgICAgICAgcmV0dXJuIHJl
dDsKPgo+IC0gICAgICAgcmV0ID0gZjJmc196ZXJvX3Bvc3RfZW9mX3BhZ2UoaW5vZGUsIG9mZnNl
dCArIGxlbiwgdHJ1ZSwgZmFsc2UpOwo+ICsgICAgICAgLyoKPiArICAgICAgICAqIElmIGlfc2l6
ZSB3aWxsIGJlIGV4dGVuZGVkLCB6ZXJvIHBvc3QtRU9GIGRhdGEgaW4gdGhlIGxhc3QgcGFnZQo+
ICsgICAgICAgICogYW5kIHdyaXRlIGl0IGJhY2ssIHNvIHRoYXQgc3RhbGUgZGF0YSBpbiByYW5n
ZSBvZiBbaV9zaXplLCBvZmZzZXQpCj4gKyAgICAgICAgKiB3b24ndCBiZSBleHBvc2VkIGFmdGVy
IGlfc2l6ZSBpcyBleHRlbmRlZC4KPiArICAgICAgICAqLwo+ICsgICAgICAgcmV0ID0gZjJmc196
ZXJvX3Bvc3RfZW9mX3BhZ2UoaW5vZGUsIG9mZnNldCArIGxlbiwgdHJ1ZSwKPiArICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICEobW9kZSAmIEZBTExPQ19GTF9LRUVQX1NJWkUp
KTsKPiAgICAgICAgIGlmIChyZXQpCj4gICAgICAgICAgICAgICAgIHJldHVybiByZXQ7Cj4KPiAt
LQo+IDIuNDkuMAo+Cj4KPgo+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCj4gTGludXgtZjJmcy1kZXZlbCBtYWlsaW5nIGxpc3QKPiBMaW51eC1mMmZzLWRl
dmVsQGxpc3RzLnNvdXJjZWZvcmdlLm5ldAo+IGh0dHBzOi8vbGlzdHMuc291cmNlZm9yZ2UubmV0
L2xpc3RzL2xpc3RpbmZvL2xpbnV4LWYyZnMtZGV2ZWwKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eC1mMmZzLWRldmVsIG1haWxpbmcgbGlzdApM
aW51eC1mMmZzLWRldmVsQGxpc3RzLnNvdXJjZWZvcmdlLm5ldApodHRwczovL2xpc3RzLnNvdXJj
ZWZvcmdlLm5ldC9saXN0cy9saXN0aW5mby9saW51eC1mMmZzLWRldmVsCg==
