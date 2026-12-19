Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78DF9606A32F
	for <linux-f2fs-devel@archiver.kernel.org>; Sat, 19 Dec 2026 07:42:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=k42iKUS/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=HBcIMdhc;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=A4sgXZbt;
	dkim=neutral header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=QW65OMwz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Content-Transfer-Encoding:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4C+YHloHJCNSOSdZkfSv5mWFHO1jR57nqsjd8QS/DJQ=; b=k42iKUS/5W1aaf
	tPFzLi8ZAdMv7zdtEM26c/rdRT3kPouavIJoNYK+1JM80stegZZLc6b0/P8+Z58JMjXkYfAumbK4l
	Q0ncnlAra0y4qC3Q+ecX6vHbQWy+3IFyEPUdLX6rc9rvM5EpaE7+y5TzE6F19oOPW6xkIY16nVo/i
	q9k=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xep5k-000000004lh-20h9;
	Sat, 19 Dec 2026 07:42:56 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <xiubo.li@clyso.com>) id 1xep5a-000000004lV-2ZqM
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 07:42:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=npkcT5zFfkIAM9yPiiJZXyeZHrUVKSJwNhFWLMEQcTU=; b=HBcIMdhcarAmoyRoIYooL2zDWp
 SlK3lB8BPq8aOFLXgNePvrTpzU9MTixfqUqi68874hv5e3gi1uN7LGu49etZL1jcL1vYZlbd/tOmQ
 zBJnACD+oHw/0urQYeTPTt8B2pUqu6nMRg0XPqFdfgFX6Gf99jNqigPDh6CShu5HJXiQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:
 Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=npkcT5zFfkIAM9yPiiJZXyeZHrUVKSJwNhFWLMEQcTU=; b=A4sgXZbteO8jhnbocq8k/Y49d4
 up/lzrQmausRnG3fQHIEKBiMBDktx2mjrj99GAHY722XXqHuZykeXlfGijrh1K0P6oq1g9y79jCNw
 JUCy5u936UmxYIsMQGocWbjA2IFyQKfLGJ0e5OFJEUo26agfbofCIczko/So+wtxqrEM=;
Received: from mail-lj1-f182.google.com ([209.85.208.182])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xep5Z-000000005CR-2Vda
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 07:42:46 +0000
Received: by mail-lj1-f182.google.com with SMTP id
 38308e7fff4ca-3bc7a073c26so17444121fa.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 23:42:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=clyso.com; s=google; t=1797666159; x=1798270959; darn=lists.sourceforge.net; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=npkcT5zFfkIAM9yPiiJZXyeZHrUVKSJwNhFWLMEQcTU=;
 b=QW65OMwz7vb0+FNsjDuKpj+dn9qnx7CZ7ENlqLWZ2dGVrLosgqPZO4aAuGyEY6Lg3h
 iltVIwaiW1x0aqlgohrxItFbEcqYym7GUcRLCuCO7R4ke6LuykHyF95M6qI0IWzArWTi
 /mEqEnp/Hf67JPgqhdBhWrQ6FEkYY32OZcJ1iKVMnyk4Z8MBN1weWHTgsoy7IHb0Xd3F
 phEID8rx+uwNMOGAIVO7jfqrDVdzHAIbJZ1e1SPJNnMTlWtetKJQKNnq9pSmlnSRXk7/
 fdc3X66ccXTLKfknFGAYuFB+BcBEiwCWWW9cD2zqUaWB0288+bHWXcOrBgwHHl0xig8/
 Ymkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797666159; x=1798270959;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=npkcT5zFfkIAM9yPiiJZXyeZHrUVKSJwNhFWLMEQcTU=;
 b=l2VYh0onUX0wgBHqk3z6Wd5oAkgw++7VImdGEWsrCeX5w4PVkRedB8Fb8A+v94eCTR
 YmTNT6mgUqW8PtHesFhH+lPad+kaSHXetmp1xuoBVzTpShnYOIJTOBD3Hm8HilRhUnP3
 iSPuQOgahabG4ynTRtMg/I9O8OXS7C4E1GsyPVQ7x8y2m2Seq60BPIue3UUaYR6uqC9L
 d3VCMm8kp7NFGDd55NBcOL0SrBh5FdKuL/v92FQbork5jTBNwkGHdjgP3ZHd6RB75Wyd
 L3QlF4VGj0gJSgNMNa38MOgowdM7TYalpIvlGTXiJuECh+UoDf6v4PtNqHixZZ4+wV3z
 /XAg==
X-Forwarded-Encrypted: i=1;
 AL+hErGoAaXiOzOtHhQhdAv117nlBe6uYxlKJxmZ1OOfzAVsX1UlVEeJ1UGw2QGkxmwBf0XmUl6uRhhfmFsZc6gssfsQ@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEXJgOl1AR+5mgnu/Xp0l7p05olX2IZbiJ+dI1Vz1TQB3p3EAE2
 dCyhotaOytoUnJ7SbMEaUGt/66DfI1wH0CKCONQIx0Wj7TE0m5ttGcPvo0Hsi8WBEYpc092CiHc
 xv/GGqEiINw==
X-Gm-Gg: AZFdTZcgRr/mUoMn5mqNWu2fPHnIz4a+d/P43rU2/KW+MN3KqfUGaWBxXhRVyydRTlO
 S8WWzezeF0tSWGSr0XvLPB3t8Ueg6VKnam23QU+ZXOc9FCscshWAGYVsmvKywMB/PWDuxhZyEI4
 K2K4ZYD5CUXlNyo7XWGw88FSAGRizQUz1mw1qEd5Ju5mKZV51ae/GddZJdEDiLeVlqF9CyY4Ru/
 gHqMX3+sX4PrXuZH4j2ggHO701Af1NxtmxeqJ7eFFkogkNMZsE7AInsptMRPWroLq58sdatv2th
 FO7cYpIWG94JFb4648SnqT7hCX2Q2WG2NtpuMxgnLrPPVXGx6XKbcHVgnnt33XRC4J2UkUZdJOa
 O6UlH4aWxTEa08wx+O/+f6OtIwJB8jQYL+im5m8VIqxlai2NyYDwJcbDh/2pdEX8Y3SjORDm4gG
 Angt2v94gci2Tw+Kys4lkk24TvIcmFtjFoVivWwDnEkifdI+FjwoKZmf486V/ydZACTp+g4Crss
 54EZeKC0Nzd8NcGwT8vZTjlAxZUw9F3edHeFkD+pMy3EBwEHwhPcEjE2cwzbWvxfArlmacy6pms
 1xz93QFov2McieqN392ez46PxypWJuWkWetQaemJmuWmedvU8NOAJ9ZKUYhzSswZvvLbx6fhr9w
 fxoba0k/ti4gbONCeQv8Dt8xDfUtzp2rtcE3nEJtp0an2Sj1cfO3uvzwbGtT+7A34uPZDcnz4E9
 1KG8bAbUY=
X-Received: by 2002:a05:600c:4689:b0:4bd:97e8:ff39 with SMTP id
 5b1f17b1804b1-4bdb256f886mr11333695e9.27.1797662483174; 
 Fri, 18 Dec 2026 22:41:23 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce?
 ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9b060c855sm1431722a91.4.2026.12.18.22.41.19
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 22:41:22 -0800 (PST)
Message-ID: <b08c8359-0a79-4dae-ace4-34b1de4a9556@clyso.com>
Date: Sat, 19 Dec 2026 07:41:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Chao Yu <chao@kernel.org>, linux-fscrypt@vger.kernel.org,
 Eric Biggers <ebiggers@kernel.org>
References: <20261218120533.2866891-3-chao@kernel.org>
 <20261218120533.2866891-4-chao@kernel.org>
Content-Language: en-US
In-Reply-To: <20261218120533.2866891-4-chao@kernel.org>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xep5Z-000000005CR-2Vda
Subject: Re: [f2fs-dev] [PATCH 2/2] fscrypt: don't report errors as policy
 violation in permitted context check
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Xiubo Li via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Xiubo Li <xiubo.li@clyso.com>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net, linux-mtd@lists.infradead.org,
 Jaegeuk Kim <jaegeuk@kernel.org>, ceph-devel@vger.kernel.org,
 linux-ext4@vger.kernel.org
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCBEZWMgMTgsIDIwMjYgYXQgMTI6MDU6MzVQTSArMDAwMCwgQ2hhbyBZdSB3cm90ZToK
ID4gTGV0J3MgaW50cm9kdWNlIGZzY3J5cHRfY2hlY2tfcGVybWl0dGVkX2NvbnRleHQoKSB3aGlj
aCByZXR1cm5zIDAgaWYKID4gcGVybWl0dGVkLCAtRVBFUk0gaWYgZm9yYmlkZGVuLCBvciBhbm90
aGVyIC1lcnJubyBjb2RlIG9uIGVycm9yLCBhbmQKID4gY29udmVydCBhbGwgY2FsbGVycyB0byBp
dCwgc28gdGhhdCB0aGV5IG9ubHkgd2FybiBvbiBhbmQgcmVwb3J0IGEgcmVhbAogPiBwb2xpY3kg
dmlvbGF0aW9uLCBhbmQgcHJvcGFnYXRlIHRoZSByZWFsIGVycm9yIG90aGVyd2lzZS4KCkkgdGVz
dGVkIHRoaXMgb24gY2VwaC1jbGllbnQgdGVzdGluZyAoNTIxMTdkMTc2ZTM5LCA3LjQuMC1yYzIs
IEtBU0FOKSwKd2l0aCBhIGZ1bGwga2VybmVsIGJ1aWx0IHdpdGggYW5kIHdpdGhvdXQgdGhlIHNl
cmllcy7CoCBUaGUgdGVzdAppbmplY3RlZCAtRU5PTUVNIHdpdGggZmFpbHNsYWIsIGxpbWl0ZWQg
dG8gc3RhY2tzIHRocm91Z2gKZnNjcnlwdF9nZXRfZW5jcnlwdGlvbl9pbmZvKCk6CgogwqAgY2Vw
aCBvcGVuLCB1bmNhY2hlZCBjaGlsZDrCoCBiZWZvcmUgMS8yOiBFSU8gKyBXQVJOSU5HCiDCoCDC
oCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCAxLzIgb25seTrCoCDCoEVQ
RVJNCiDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCAxLzIgKyAy
LzI6wqAgRU5PTUVNCiDCoCBjZXBoIHJlbmFtZSBpbnRvIHN1YmRpcjrCoCDCoCBFWERFViAtPiBF
Tk9NRU0KIMKgIGV4dDQvZjJmcyBsb29rdXAgb2Ygc3ViZGlyOiBFUEVSTSArICJJbmNvbnNpc3Rl
bnQgZW5jcnlwdGlvbgogwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqAgY29udGV4dHMiIC0+IEVOT01FTSwgbm8gd2FybmluZwogwqAgZXh0NC9mMmZzIHJlbmFtZSBh
bmQgbGluazrCoCBFWERFViAtPiBFTk9NRU0KCkEgcmVhbCBwb2xpY3kgbWlzbWF0Y2ggKGFub3Ro
ZXIga2V5LCBvciBhbiB1bmVuY3J5cHRlZCBjaGlsZCkgc3RpbGwKZ2l2ZXMgRVBFUk0gb24gb3Bl
biBhbmQgRVhERVYgb24gbGluay9yZW5hbWUsIG9uIGNlcGguwqAgVGhlcmUgd2FzIG5vCktBU0FO
IHJlcG9ydCBpbiBhbnkgcnVuLsKgIGZzL3tjcnlwdG8sY2VwaCxleHQ0LGYyZnMsdWJpZnN9IGFs
c28gYnVpbGQKd2l0aCBXPTEgYW5kIG5vIG5ldyB3YXJuaW5ncywgd2l0aCBVQklGUyBlbmFibGVk
IGFuZCB3aXRoCkNPTkZJR19GU19FTkNSWVBUSU9OPW4uCgpUd28gb3RoZXIgY2hhbmdlcyBhcmUg
bm90IGluIHRoZSB0YWJsZSBpbiB0aGUgY29tbWl0IG1lc3NhZ2U6CgoxKSBjZXBoOiBpZiB0aGUg
TURTIHNlbmRzIGFuIGZzY3J5cHRfYXV0aCB0aGF0IGNlcGhfY3J5cHRfZ2V0X2NvbnRleHQoKQog
wqAgwqBjYW5ub3QgcGFyc2UsIGl0IHJldHVybnMgLUVOT0JVRlMuwqAgSSBzZXQgc3VjaCBhIHZh
bHVlIGZyb20gbGliY2VwaGZzOgogwqAgwqAxIGJ5dGUgbG9uZyBpbiBvbmUgdGVzdCwgYW4gdW5r
bm93biBjZmFfdmVyc2lvbiBpbiB0aGUgb3RoZXIuwqAgT24gdGhlCiDCoCDCoGZpcnN0IG9wZW4o
KSwgbGluaygpIGFuZCByZW5hbWUoKSwgdGhlIGVycm9yIGNoYW5nZXM6CgogwqAgwqAgwqBvcGVu
OsKgIMKgIMKgIMKgIMKgRVBFUk0gLT4gRU5PQlVGUwogwqAgwqAgwqBsaW5rL3JlbmFtZTrCoCBF
WERFViAtPiBFTk9CVUZTCgogwqAgwqBUaGUgIkluY29uc2lzdGVudCBlbmNyeXB0aW9uIGNvbnRl
eHQiIG1lc3NhZ2UgaXMgZ29uZTsgb25seQogwqAgwqAiZnNjcnlwdCAoY2VwaCwgaW5vZGUgLi4u
KTogRXJyb3IgLTEwNSBnZXR0aW5nIGVuY3J5cHRpb24gY29udGV4dCIKIMKgIMKgaXMgbGVmdC7C
oCBUbyBiZSBmYWlyLCBhIHNlY29uZCBvcGVuKCkgb2YgdGhlIHNhbWUgZmlsZSBhbHJlYWR5CiDC
oCDCoGZhaWxlZCB3aXRoIEVOT0JVRlMgYmVmb3JlIHRoaXMgcGF0Y2gsIHRocm91Z2gKIMKgIMKg
ZnNjcnlwdF9maWxlX29wZW4oKSAtPiBmc2NyeXB0X3JlcXVpcmVfa2V5KCkuwqAgSXMgRU5PQlVG
UyB3aGF0IHdlCiDCoCDCoHdhbnQgdG8gcmV0dXJuIHRvIHVzZXJzcGFjZSBmb3IgYSBicm9rZW4g
Y29udGV4dD8KCjIpIGV4dDQ6IEkgcmVtb3ZlZCB0aGUgZW5jcnlwdGlvbiB4YXR0ciBvZiBhIHN1
YmRpcmVjdG9yeSBvZmZsaW5lIHdpdGgKIMKgIMKgImRlYnVnZnMgLXcgLVIgJ2VhX3JtIDxpbm8+
IGMnIiBhbmQga2VwdCB0aGUgZW5jcnlwdCBmbGFnLiBMb29rdXAKIMKgIMKgbm93IGZhaWxzIHdp
dGggRU5PREFUQSBpbnN0ZWFkIG9mIEVQRVJNLCBhbmQgdGhlICJJbmNvbnNpc3RlbnQKIMKgIMKg
ZW5jcnlwdGlvbiBjb250ZXh0cyIgd2FybmluZyBpcyBnb25lOyBvbmx5ICJFcnJvciAtNjEgZ2V0
dGluZwogwqAgwqBlbmNyeXB0aW9uIGNvbnRleHQiIGlzIGxlZnQuwqAgVGhlIGtlcm5lbC1kb2Mg
c2F5cyB0aGUgbG9va3VwL29wZW4KIMKgIMKgY2hlY2sgaXMgdGhlcmUgZm9yICJtYWxpY2lvdXMg
b2ZmbGluZSB2aW9sYXRpb25zIi7CoCBFcmljLCBzaG91bGQgYQogwqAgwqBtaXNzaW5nIGNvbnRl
eHQgb24gYW4gaW5vZGUgdGhhdCBoYXMgdGhlIGVuY3J5cHQgZmxhZyBzdGlsbCBiZQogwqAgwqB0
cmVhdGVkIGFzIGEgdmlvbGF0aW9uP8KgIEVpdGhlciB3YXksIHRoZSByb3cgImVycm9yIGdldHRp
bmcKIMKgIMKgY29udGV4dC9wb2xpY3ksIGUuZy4gLUVOT01FTSIgcmVhZHMgYXMgaWYgb25seSB0
cmFuc2llbnQgZXJyb3JzCiDCoCDCoGNoYW5nZS4KCiA+IC1FWFBPUlRfU1lNQk9MKGZzY3J5cHRf
aGFzX3Blcm1pdHRlZF9jb250ZXh0KTsKID4gK0VYUE9SVF9TWU1CT0xfR1BMKGZzY3J5cHRfY2hl
Y2tfcGVybWl0dGVkX2NvbnRleHQpOwoKVGhlIGV4cG9ydCBjaGFuZ2UgaXMgbm90IG1lbnRpb25l
ZCBpbiB0aGUgY29tbWl0IG1lc3NhZ2UuCgogPiBDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZwoK
VGhpcyBkb2VzIG5vdCBhcHBseSB0byB2Ni4xMiBvciB2Ni4xODogZnMvY3J5cHRvL2hvb2tzLmMg
YW5kCmZzL2V4dDQvbmFtZWkuYyBjb25mbGljdCB0aGVyZSwgZXZlbiB3aXRoIDEvMiBhcHBsaWVk
LsKgIFRvZ2V0aGVyIHdpdGgKdGhlIGVycm5vIGNoYW5nZXMgYWJvdmUsIG1heWJlIGl0IGlzIGJl
dHRlciB3aXRob3V0IENjOiBzdGFibGUuwqAgMS8yCmFsb25lIGFscmVhZHkgZml4ZXMgdGhlIGNl
cGggV0FSTklORy9FSU8sIGFuZCBpdCBhcHBsaWVzIHRvIHY2LjEyIGFuZAp2Ni4xOCBhcyBpcy4K
Ck5pdDogY2hlY2twYXRjaCAtLXN0cmljdCByZXBvcnRzIDYgIkFsaWdubWVudCBzaG91bGQgbWF0
Y2ggb3BlbgpwYXJlbnRoZXNpcyIgY2hlY2tzOiBmcy9jZXBoL2ZpbGUuYzo5OTQsOTk4LCBmcy9j
cnlwdG8vaG9va3MuYzoxMTgsMTI1LApmcy9leHQ0L25hbWVpLmM6MTgwMSBhbmQgZnMvZjJmcy9u
YW1laS5jOjU0Ni4KCk5vdCBjYXVzZWQgYnkgdGhpcyBzZXJpZXMsIGJ1dCBJIG5vdGljZWQgaXQg
d2hpbGUgdGVzdGluZzoKY2VwaF9hdG9taWNfb3BlbigpIGlzIHRoZSBvbmx5IHBsYWNlIHdoZXJl
IGNlcGggZG9lcyB0aGlzIGNoZWNrLgpjZXBoX2xvb2t1cCgpIGRvZXMgbm90IGRvIGl0IChleHQ0
LCBmMmZzIGFuZCB1YmlmcyBkbyBpdCBpbiBsb29rdXApLgpTbyBmb3IgYSBkaXJlY3Rvcnkgd2l0
aCBhIG1pc21hdGNoZWQgb3IgbWlzc2luZyBjb250ZXh0LCBvbmx5IHRoZQpmaXJzdCB1bmNhY2hl
ZCBvcGVuKCkgZmFpbHMuwqAgVGhlIHNlY29uZCBvcGVuKCkgb2YgdGhlIHNhbWUgZGlyZWN0b3J5
CnN1Y2NlZWRzLCBhbmQgc28gZG9lcyBzdGF0KCkgZm9sbG93ZWQgYnkgb3BlbigpLsKgIFRoaXMg
aGFwcGVucyB3aXRob3V0CnRoZSBzZXJpZXMsIHdpdGggMS8yIGFsb25lLCBhbmQgd2l0aCBib3Ro
LsKgIFJlZ3VsYXIgZmlsZXMgYXJlIHN0aWxsCnJlZnVzZWQgYnkgZnNjcnlwdF9maWxlX29wZW4o
KS7CoCBUaGF0IGlzIGEgc2VwYXJhdGUgY2VwaCBpc3N1ZS4KClRoYW5rcywKLSBYaXVibwoKCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eC1mMmZz
LWRldmVsIG1haWxpbmcgbGlzdApMaW51eC1mMmZzLWRldmVsQGxpc3RzLnNvdXJjZWZvcmdlLm5l
dApodHRwczovL2xpc3RzLnNvdXJjZWZvcmdlLm5ldC9saXN0cy9saXN0aW5mby9saW51eC1mMmZz
LWRldmVsCg==
