Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 882E3606A339
	for <linux-f2fs-devel@archiver.kernel.org>; Wed,  9 Dec 2026 12:10:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=XG0Fy7dH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=cwqx73dG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=TkiH1IQH;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mt9Sxg8q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:To:Message-ID:Date:From:In-Reply-To:References:MIME-Version:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=adM2wYTdZgJ8L4GdCadbWm7K9d1DKHdVuCUQyBTJh2M=; b=XG0Fy7dHr/dtPD4+qNpoWGCRVm
	YDf5r/oBlQBap2Aj32Zi2ccD9vOMtvW3wYAsd/68FcFihFbbQ3mYy9g5ua6/daGIVsLCTnHgF6OzN
	Yj9edOqHWrb+ZYoKKYgxuuWAkbuNHdXvJnuX4WeNGG4YLTC4Ib2c3DwUrjf2XeP61d3Q=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbGVL-000000004r0-16hi;
	Wed, 09 Dec 2026 12:10:39 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <shyckless@gmail.com>) id 1xbGVJ-000000004qs-1MCe
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 12:10:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:Cc:To:
 Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=EF6ORL1prnGFhGbmtATylWJTMVXP6XfCkj54VkHWos0=; b=cwqx73dGCUKXnVuRB2KFc65ORe
 XdFK9P0OxlE3M9qbY+9uNbN7TaMgdgfPGXxjDZzOlmbfU30eq5MYy0k6nwdEFUzKgPWQ/n444RVSk
 PHOeL1xTNnRvriXbmBIv6QGTyEQw2SpglovLm7hLq7QMzsZHWU5OdPDVOFfrOwWzJjEE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From
 :In-Reply-To:References:MIME-Version:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=EF6ORL1prnGFhGbmtATylWJTMVXP6XfCkj54VkHWos0=; b=TkiH1IQHMnjqqSkaWNB7aEjZMT
 UnyLJaGyhkgFaqH6ka//wfgXPr8v3NvXOtffUne9/LgBT8D/Y2+eXxgHQ1c+ltlC15lv0P2jdKOnY
 ZybgG9yLO7g/PgqKEy/Cphw8tJac+YfIZJodEf+CSmU+dTGXoy8jaZbrcI8kcyUAKPms=;
Received: from mail-wm1-f43.google.com ([209.85.128.43])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbGVG-000000000Q5-1ddE
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 12:10:37 +0000
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso6866525e9.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Wed, 09 Dec 2026 04:10:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796818228; cv=none;
 d=google.com; s=arc-20260327;
 b=iZ77gMIHniArHmMUVwT/IBToOM++ZRtkO4lTDF8dHr2AscYjqp7Ro69h9vcUHO5kli
 298uvgGoHRcb7X1Y11CqEa+VVYFoi+UphyC3RbpVCCrfRFTMGrUlsB9Dsud0G08KVm9Y
 yR8MAWTNiih0Qmi0UiXCyhoaAfzHnQ4BtQSvw2qSZqpnyJCCmOFAxjbVg/2u2HULJ9iA
 xU5VtuPf8okNaM/UtvVqXET27VSAYW54ebs2hJITWkbplxNCgNI3h64FTEt31l9BNe1r
 mEs9x3PMEio36VEjvMez1C4QuNHyB51Fr0idl8tdEG5okCLbKqBAJsNO5KF7X47LF0wR
 5YHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=EF6ORL1prnGFhGbmtATylWJTMVXP6XfCkj54VkHWos0=;
 fh=5OxOuXTqRONfi3fTOSH7ReEtRibrObLm9LE89pEFFcA=;
 b=aC3RXjwnLgdZHJBRCej02JDpzcV5bBnuON+OHpQ3VcprWk//K8jTUH0z6ErYY7gMSR
 ASQlK40neUTkunH4JR6hAH/5X3088n+BEjK48p3S1kmYRu7iV9fEx9x8/HDhqEe1y/Y+
 GO5v0J9rydBaK580y6kyKy7danVEi5DFctkaiv72Va6PxnMRTGZnmvICSoSciw+LmaW/
 qiTrKw3vlDFFp96ORYT1wSEXzScbNrIm3qLPP6Nu+XQnjZU8MIiYr5dYjMV8Qj6n6MyC
 3fLsCFqlH9V7ypukCbXHV0mQKxMki6+Ew2BNCZM9ibEO5eNE9BKvBIo/4nhwBgpAKGuR
 GrOg==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796818228; x=1797423028; darn=lists.sourceforge.net;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=EF6ORL1prnGFhGbmtATylWJTMVXP6XfCkj54VkHWos0=;
 b=Mt9Sxg8q5P0Ol1Cx77V+O1SP5QLnxV7349DehgMXaUN4b8TtdxqAGQA57arONW46oX
 6zj8IBZSVgF+kve/psggjbZrZaqqPbf3y/du4l8lE0XpSzDlzW94ZVx7LlOejETDe6Ig
 4V3V13CYUm/wOkqOA2OsNVL3kDzoLlyS3fGIOK1EISlJyZxLgpad597sB+SuDIEajWG5
 5EyUEvppfBWsyuP2iGgf+ST9ItgUAbLnLhg6ZKvsyz14kjx1QZn5F15phW6uiXUMemwA
 nAm3SKieRw2OYPpbaKLMQIPsaiadzhnoXVXm2TgRsMWncymhumZr9/ZZKW9fB6p008KM
 ZvVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796818228; x=1797423028;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=EF6ORL1prnGFhGbmtATylWJTMVXP6XfCkj54VkHWos0=;
 b=j/K3n2ERrQCyAPk2iK30wEc6laO4WvyJKq9bxxVNy4mszDVVVUTnvHN0oUqQqsgAQI
 HAdagBskjSIyqHqch/dkoex9fXJQBamYWI+yBVpxe7oC8qCSRI1Mu5TYHthqAVPD1TBB
 jaoZOZ5gSHFpdUSCBqMYsW4kDco05h0124im4vG1gBluP4pnoRLZJLyEnUUx2fENgmWg
 yYkq5e6is/iPHVoiXwYFeQo8KkCFme2aHRNq/3vtVYfjPxN7y9I+durDx5MV5kNYYySY
 5YEtwrpm2mNgzf3+3L3zCNPJXAzUWVg0BBYchJqo21zhloOa3OOLBR4fqkIXrdb5GuUo
 U4vQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHjsdH7mzNInCBgFCFS8FALdj4J3aCiO2D30Pu2etK/xBTPBSn3FToSjhO6j44/lt8MqNdGDZmf2FnSC64ivg7Y@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9NXKJQHUB5YWEa/zyFZAbme8r6/9SHlc51FqUPCUD6v1BOErth
 bHonZg7nejiKo5m51FWWWd6CDgI0ZPDkD13nU42zsntndngOa9yBU0l1iy3ANRipqrLDveN9B7L
 8M8cGY+VDN2nzp2Ys0/V4biseDWJ4XDHTGb5B4mw=
X-Gm-Gg: AZFdTZdCcBTXbAgc9/occRJu4z5UWk59AH/z6smwKGlP8H4StPSCONZNTg9yrq6FWKe
 +FqbUdHS/6Z6bw1/OvkrK63nfKUyAff0wa0x+UHcswdbRuC7ygJAvPLRdXU90MvvaQ68hwATnGz
 YuV0MRBDm1q/9KX9m0vvBpFBzn4DQlJ+89qF3gJR+buqa8l0b/YtRMyLs4LxajtQFrsGNuGOTIM
 sGkvKnsWQvr21LbhJY1MZ52715lvW/ZYbYrm3NgHC4BtAJnecKSYXdmJaYqqDoQUHJBpsyA4wYR
 GJy0kj9jTHjy4czgPk12/iK+EsrurWCKIrHqjHwTf0W3pMcQEPoCPXSHgxe4Y4gVoh28joWMOZE
 AGFjb4ZiRxAzmCyzvrYoqfpUmCWnKwTxn14X9qGrHo/bqgcsTkSkqD8G+zEcszYW5J8I4SeC3eW
 Ze2jcLZ/4T5e9HO2w=
X-Received: by 2002:a05:600c:4e8f:b0:4a2:c2b:a91b with SMTP id
 5b1f17b1804b1-4bc0ed14c54mr47845035e9.10.1796818227517; Wed, 09 Dec 2026
 04:10:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261118-f2fs-gc-v1-1-297612253f6c@gmail.com>
 <2c62efde-f872-49c9-a5b5-8d3107c75751@kernel.org>
In-Reply-To: <2c62efde-f872-49c9-a5b5-8d3107c75751@kernel.org>
From: Wong Steve <shyckless@gmail.com>
Date: Wed, 9 Dec 2026 20:10:14 +0800
X-Gm-Features: Aa3M54pFON7HJyhmY70UYTTIc3-SnLIEcz3CUMPaOssnm8tregMbGqDWdVbgLDs
Message-ID: <CA+X8SdhPJsf5KfEF_3QPxDnvnAbTLtp9N+k_EJ2M4AaZGy_trQ@mail.gmail.com>
To: Chao Yu <chao@kernel.org>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbGVG-000000000Q5-1ddE
Subject: Re: [f2fs-dev] [PATCH] f2fs: don't read inode->i_ino after iput()
 in gc_data_segment()
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: jaegeuk@kernel.org, linux-kernel@vger.kernel.org,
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

SGkgQ2hhbywKCiAgT24gMTIvOS8yNiwgQ2hhbyBZdSB3cm90ZToKICA+IFRoZSBzaW1pbGFyIHBh
dGNoIGZyb20gV2VudGFvIExpYW5nOgogID4KICA+IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2xp
bnV4LWYyZnMtZGV2ZWwvMjMzNjE2YTctNzk4ZS00MjI5LTk3ZTQtMDkxOWNjNjFmYzQwQGtlcm5l
bC5vcmcKICA+IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2xpbnV4LWYyZnMtZGV2ZWwvMjAyNjEy
MDcwNzExMDQuMzc5MDk1NS0yLWNoYW9Aa2VybmVsLm9yZwoKICBUaGFua3MgZm9yIHBvaW50aW5n
IGl0IG91dC4gV2VudGFvJ3MgcGF0Y2ggaXMgdGhlIHNhbWUgY2hhbmdlLCBzbyBwbGVhc2UKICBn
byBhaGVhZCB3aXRoIGl0IGFuZCBkcm9wIG1pbmUuCgogIEZvciB0aGUgcmVjb3JkLCBJIHBvc3Rl
ZCBtaW5lIG9uIDExLTE4OgogIGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2FsbC8yMDI2MTExOC1m
MmZzLWdjLXYxLTEtMjk3NjEyMjUzZjZjQGdtYWlsLmNvbS8KCiAgSWYgeW91IHRoaW5rIGl0IGZp
dHMsIGNvdWxkIHlvdSBhZGQKCiAgUmVwb3J0ZWQtYnk6IFN1eXVhbiBXYW5nIDxzdGV2ZXdvbmdA
aHVzdC5lZHUuY24+CgogIHdoZW4gYXBwbHlpbmcgV2VudGFvJ3MgcGF0Y2g/IE5vIHByb2JsZW0g
aWYgbm90LgoKICBUaGFua3MsCiAgU3V5dWFuCgpDaGFvIFl1IDxjaGFvQGtlcm5lbC5vcmc+IOS6
jjIwMjblubQxMuaciDnml6XlkajkuIkgMjA6MDXlhpnpgZPvvJoKPgo+IE9uIDExLzE4LzI2IDIw
OjUzLCBTdXl1YW4gV2FuZyB2aWEgQjQgUmVsYXkgd3JvdGU6Cj4gPiBGcm9tOiBTdXl1YW4gV2Fu
ZyA8c3RldmV3b25nQGh1c3QuZWR1LmNuPgo+ID4KPiA+IFdoZW4gZ2NfZGF0YV9zZWdtZW50KCkg
ZmluZHMgYW4gaW5vZGUgdGhhdCBoYXMgYm90aCB0aGUgaW5saW5lLWRhdGEgZmxhZwo+ID4gYW5k
IGEgZGF0YSBibG9jaywgaXQgcHV0cyB0aGUgaW5vZGUgYmVmb3JlIGxvZ2dpbmcgdGhlIGVycm9y
Ogo+ID4KPiA+ICAgICAgIGlwdXQoaW5vZGUpOwo+ID4gICAgICAgc2V0X3NiaV9mbGFnKHNiaSwg
U0JJX05FRURfRlNDSyk7Cj4gPiAgICAgICBmMmZzX2Vycl9yYXRlbGltaXRlZChzYmksCj4gPiAg
ICAgICAgICAgICAgICJpbm9kZSAlbGx1IGhhcyBib3RoIGlubGluZV9kYXRhIGZsYWcgYW5kICIK
PiA+ICAgICAgICAgICAgICAgImRhdGEgYmxvY2ssIG5pZD0ldSwgb2ZzX2luX25vZGU9JXUiLAo+
ID4gICAgICAgICAgICAgICBpbm9kZS0+aV9pbm8sIGRuaS5uaWQsIG9mc19pbl9ub2RlKTsKPiA+
Cj4gPiBBdCB0aGlzIHBvaW50IHRoZSBpbm9kZSBoYXMgbm90IGJlZW4gYWRkZWQgdG8gdGhlIEdD
IGlub2RlIGxpc3QgYW5kCj4gPiBpX2djX3J3c2VtIGhhcyBub3QgYmVlbiB0YWtlbiwgc28gbm90
aGluZyBlbHNlIGlzIGhvbGRpbmcgaXQuIGlwdXQoKQo+ID4gbWF5IGRyb3AgdGhlIGxhc3QgcmVm
ZXJlbmNlLCBzbyByZWFkaW5nIGlub2RlLT5pX2lubyBmb3IgdGhlIG1lc3NhZ2UgaXMKPiA+IGEg
dXNlLWFmdGVyLWZyZWUuCj4gPgo+ID4gTW92ZSB0aGUgaXB1dCgpIGJlbG93IHRoZSBlcnJvciBt
ZXNzYWdlIHNvIGlfaW5vIGlzIHJlYWQgd2hpbGUgdGhlCj4gPiByZWZlcmVuY2UgaXMgc3RpbGwg
aGVsZC4KPiA+Cj4gPiBGb3VuZCB3aXRoIGEgc3RhdGljIGFuYWx5c2lzIHRvb2wgYW5kIGNoZWNr
ZWQgYnkgaGFuZC4KPgo+IFRoZSBzaW1pbGFyIHBhdGNoIGZyb20gV2VudGFvIExpYW5nOgo+Cj4g
aHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvbGludXgtZjJmcy1kZXZlbC8yMzM2MTZhNy03OThlLTQy
MjktOTdlNC0wOTE5Y2M2MWZjNDBAa2VybmVsLm9yZwo+IGh0dHBzOi8vbG9yZS5rZXJuZWwub3Jn
L2xpbnV4LWYyZnMtZGV2ZWwvMjAyNjEyMDcwNzExMDQuMzc5MDk1NS0yLWNoYW9Aa2VybmVsLm9y
Zwo+Cj4gVGhhbmtzLAo+Cj4gPgo+ID4gRml4ZXM6IGZjMDEwMDhjOTJmNCAoImYyZnM6IGZpeCB0
byBkbyBzYW5pdHkgY2hlY2sgb24gRjJGU19JTkxJTkVfREFUQSBmbGFnIGluIGlub2RlIGR1cmlu
ZyBHQyIpCj4gPiBDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZwo+ID4gQ28tZGV2ZWxvcGVkLWJ5
OiBLYWl4dWFuIExpIDxrYWl4dWFuLmxpQG50dS5lZHUuc2c+Cj4gPiBTaWduZWQtb2ZmLWJ5OiBL
YWl4dWFuIExpIDxrYWl4dWFuLmxpQG50dS5lZHUuc2c+Cj4gPiBTaWduZWQtb2ZmLWJ5OiBTdXl1
YW4gV2FuZyA8c3RldmV3b25nQGh1c3QuZWR1LmNuPgo+ID4gLS0tCj4gPiBDb21waWxlIHRlc3Rl
ZCBvbmx5ICh4ODZfNjQsIFc9MSBhbmQgc3BhcnNlIHNob3cgbm8gbmV3IHdhcm5pbmdzKS4gVGhl
Cj4gPiB1c2UtYWZ0ZXItZnJlZSBpcyBpbiB0aGUgY29ycnVwdGVkLWlub2RlIGVycm9yIHBhdGgg
YW5kIGhhc24ndCBiZWVuCj4gPiByZXByb2R1Y2VkIGF0IHJ1bnRpbWUuCj4gPiAtLS0KPiA+ICBm
cy9mMmZzL2djLmMgfCAyICstCj4gPiAgMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAx
IGRlbGV0aW9uKC0pCj4gPgo+ID4gZGlmZiAtLWdpdCBhL2ZzL2YyZnMvZ2MuYyBiL2ZzL2YyZnMv
Z2MuYwo+ID4gaW5kZXggNWI5NDhjOTJmOTgxLi5lZGJmYjQ1ZjE1ZmMgMTAwNjQ0Cj4gPiAtLS0g
YS9mcy9mMmZzL2djLmMKPiA+ICsrKyBiL2ZzL2YyZnMvZ2MuYwo+ID4gQEAgLTE2NjQsMTIgKzE2
NjQsMTIgQEAgc3RhdGljIGludCBnY19kYXRhX3NlZ21lbnQoc3RydWN0IGYyZnNfc2JfaW5mbyAq
c2JpLCBzdHJ1Y3QgZjJmc19zdW1tYXJ5ICpzdW0sCj4gPiAgICAgICAgICAgICAgICAgICAgICAg
fQo+ID4KPiA+ICAgICAgICAgICAgICAgICAgICAgICBpZiAoZjJmc19oYXNfaW5saW5lX2RhdGEo
aW5vZGUpKSB7Cj4gPiAtICAgICAgICAgICAgICAgICAgICAgICAgICAgICBpcHV0KGlub2RlKTsK
PiA+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHNldF9zYmlfZmxhZyhzYmksIFNCSV9O
RUVEX0ZTQ0spOwo+ID4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgZjJmc19lcnJfcmF0
ZWxpbWl0ZWQoc2JpLAo+ID4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAi
aW5vZGUgJWxsdSBoYXMgYm90aCBpbmxpbmVfZGF0YSBmbGFnIGFuZCAiCj4gPiAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICJkYXRhIGJsb2NrLCBuaWQ9JXUsIG9mc19pbl9u
b2RlPSV1IiwKPiA+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgaW5vZGUt
PmlfaW5vLCBkbmkubmlkLCBvZnNfaW5fbm9kZSk7Cj4gPiArICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICBpcHV0KGlub2RlKTsKPiA+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGNv
bnRpbnVlOwo+ID4gICAgICAgICAgICAgICAgICAgICAgIH0KPiA+Cj4gPgo+ID4KPiA+Cj4gPgo+
CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgt
ZjJmcy1kZXZlbCBtYWlsaW5nIGxpc3QKTGludXgtZjJmcy1kZXZlbEBsaXN0cy5zb3VyY2Vmb3Jn
ZS5uZXQKaHR0cHM6Ly9saXN0cy5zb3VyY2Vmb3JnZS5uZXQvbGlzdHMvbGlzdGluZm8vbGludXgt
ZjJmcy1kZXZlbAo=
