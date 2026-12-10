Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 701EB606A684
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 10 Dec 2026 02:46:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Ve//zkC+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=PIA8Gs3i;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=k5x5R6tM;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nZI2BkeM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JU7x1SOXS70EoAittlUpAeSV7JHxrYlh9bLc570FZU8=; b=Ve//zkC+H0GB4o
	RHmOx/mNw+BvEObcGNFVTaXWuaz3852WAVFQV/xRXRGQQy6EILbRhyyNunD0zTbWawR4SsIUQP2w8
	AbZ12FmPddvZvQXgmf8oXVbcvsYD4jZdmOwyr7Qn/OjUo1n5xQRBGxoP/wvRMSNZexaHRDME9tSvc
	EVU=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbUAp-000000007RU-2Ar1;
	Thu, 10 Dec 2026 02:46:23 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xbUAg-000000007RJ-2BMc
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 02:46:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=lUpnow6vCivlyDCc2qx6CY4HB1Ewicm03PSwE/RgZKc=; b=PIA8Gs3iHoP/eLxEEJ63OTLlfs
 8NEj1ApjxddkzhakUb6qr2/kHDy/PNngPct0dT8GUYoJSEzA/AqiTky2D54rbU6ecAZCIim6M2W36
 bTDKN5tIH+hQggQr/MVv1RAXVJzu+xbq+6m7h+Fsgftejkb5jWtICGnDZltjCV6kKBYw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=lUpnow6vCivlyDCc2qx6CY4HB1Ewicm03PSwE/RgZKc=; b=k5x5R6tMD/Hjd4K0/rWopkaQih
 WiL857SeBmV41kemeCV7OfrFVLuBEREG73mXnLsWWmqxhCDEbl0qliqbSkSOOnWpz27bauiN73aWQ
 Z1P7dIVixyTS4dpLWDuTUugifWHUqbpeE+0ygc3e2Jo2u5zptbtRM6tXocc85yNnfxlE=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbUAf-000000006Dv-2PNz
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 02:46:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3CDD14120A;
 Thu, 10 Dec 2026 02:46:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 860011F0092B;
 Thu, 10 Dec 2026 02:46:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796870768;
 bh=lUpnow6vCivlyDCc2qx6CY4HB1Ewicm03PSwE/RgZKc=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=nZI2BkeMgQIbn7uV7eCMUdnhwhwhRIraj0bf86wSpBK3aU51KpDawx217pbp0r4m6
 DZfaUpwHlN2IqSEpfBuA7A9oQFZiZXIzHxJdjr34PlUSMzeCg/mhgOr4H9jYmBo+S0
 dbrTeJv4QxcaYSr7ngJhAn5KmP2J9N7lgTGVfK3nk601PddgdQT0uFdUGCq/JwwJzs
 iYyYc5Y20HeqWI4Vfm5gv4XCeD/+c7wWR2DFkaXezUPAGq2ozmvZe7UNYFBvE8y1xz
 brtGE0cH++hBvdkPb1eIk8bQaN1xArKLzaMLOIuJoakNrWoMNSZ6IiYSwypcxceyDR
 pCz3uxALfPZrQ==
Message-ID: <b93b0742-f9c0-405e-9f41-c675174d475e@kernel.org>
Date: Thu, 10 Dec 2026 10:46:04 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Daeho Jeong <daeho43@gmail.com>
References: <20261208085814.1779213-7-chao@kernel.org>
 <20261208085814.1779213-12-chao@kernel.org>
 <CACOAw_wqQnrHiHomi7xEu+BHpj31XFqP3MdjAipfdh0aAGTONQ@mail.gmail.com>
Content-Language: en-US
In-Reply-To: <CACOAw_wqQnrHiHomi7xEu+BHpj31XFqP3MdjAipfdh0aAGTONQ@mail.gmail.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbUAf-000000006Dv-2PNz
Subject: Re: [f2fs-dev] [PATCH v2 6/6] f2fs: atomic: fix to disallow
 shrinking atomic file via truncate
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
Cc: Daeho Jeong <daehojeong@google.com>, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 jaegeuk@kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTIvMTAvMjYgMDA6NTUsIERhZWhvIEplb25nIHdyb3RlOgo+IE9uIFR1ZSwgRGVjIDgsIDIw
MjYgYXQgMTI6NTnigK9BTSBDaGFvIFl1IHZpYSBMaW51eC1mMmZzLWRldmVsCj4gPGxpbnV4LWYy
ZnMtZGV2ZWxAbGlzdHMuc291cmNlZm9yZ2UubmV0PiB3cm90ZToKPj4KPj4gRnJvbTogQ2hhbyBZ
dSA8Y2hhb0BrZXJuZWwub3JnPgo+Pgo+PiBJbiBmMmZzX3NldGF0dHIoKSwgdHJ1bmNhdGluZyBh
biBhdG9taWMgZmlsZSB0byBhIHNtYWxsZXIgb3IgdGhlIHNhbWUgc2l6ZQo+PiBjYWxscyBmMmZz
X3RydW5jYXRlKCkgb24gdGhlIG9yaWdpbmFsIGlub2RlLCB3aGljaCBjYW4ndCBiZSByb2xsZWQg
YmFjayBieQo+PiBhYm9ydGluZyB0aGUgYXRvbWljIHdyaXRlOgo+Pgo+PiAxLiBJdCB6ZXJvZXMg
YW5kIGRpcnRpZXMgdGhlIHBhcnRpYWwgbGFzdCBibG9jayB2aWEgdGhlIG9yaWdpbmFsIGlub2Rl
LAo+PiAgICB3aGlsZSB0aGUgZm9saW8gbWF5IGhvbGQgdW5jb21taXR0ZWQgZGF0YSBhbmQgaGF2
ZSBsb3N0IGl0cyBhdG9taWMgZmxhZwo+PiAgICBhZnRlciBpdCB3YXMgd3JpdHRlbiBiYWNrIHRv
IHRoZSBDT1cgaW5vZGUsIGFuZCBpdCBmcmVlcyBjb21taXR0ZWQKPj4gICAgYmxvY2tzIGJleW9u
ZCB0aGUgbmV3IHNpemU6Cj4+Cj4+ICAgIHdyaXRlIDEwMDAwIGJ5dGVzIG9mIDB4NDEsIGZzeW5j
ICAgICAgIGNvbW1pdHRlZCBkYXRhCj4+ICAgIGlvY3RsKEYyRlNfSU9DX1NUQVJUX0FUT01JQ19X
UklURSkKPj4gICAgcHdyaXRlKDkwNCBieXRlcyBvZiAweDU1LCA0MDk2KSAgICAgICAgdW5jb21t
aXR0ZWQgZGF0YQo+PiAgICBzeW5jX2ZpbGVfcmFuZ2UoMCwgMTYzODQsIFdBSVRfQkVGT1JFIHwg
V1JJVEUgfCBXQUlUX0FGVEVSKQo+PiAgICBmdHJ1bmNhdGUoNTAwMCkKPj4gICAgc3luY19maWxl
X3JhbmdlKDAsIDE2Mzg0LCBXQUlUX0JFRk9SRSB8IFdSSVRFIHwgV0FJVF9BRlRFUikKPj4gICAg
aW9jdGwoRjJGU19JT0NfQUJPUlRfQVRPTUlDX1dSSVRFKQo+Pgo+PiAgICBBZnRlciB0aGUgYWJv
cnQsIHRoZSBvcmlnaW5hbCBmaWxlIGhhcyA5MDQgYnl0ZXMgb2YgYWJvcnRlZCAweDU1LCBhbmQK
Pj4gICAgb25lIDRLQiBibG9jayBvZiB6ZXJvZXMsIHcvIDRLQiBvciAxNktCIGJsb2Nrcy4KPj4K
Pj4gMi4gSW4gYXRvbWljIHJlcGxhY2UgbW9kZSwgaV9zaXplIG9ubHkgY292ZXJzIHRoZSBuZXcg
ZGF0YSwgc28gZXZlbgo+PiAgICB0cnVuY2F0aW5nIHRvIHRoZSBjdXJyZW50IGlfc2l6ZSBmcmVl
cyBjb21taXR0ZWQgZGF0YToKPj4KPj4gICAgd3JpdGUgNTEyS0IsIGZzeW5jICAgICAgICAgICAg
ICAgICAgICAgY29tbWl0dGVkIGJsb2NrcyAwLi4xMjcKPj4gICAgaW9jdGwoRjJGU19JT0NfU1RB
UlRfQVRPTUlDX1JFUExBQ0UpICAgaV9zaXplID0gMAo+PiAgICBwd3JpdGUoMCwgMTAwMDAwKSAg
ICAgICAgICAgICAgICAgICAgICB3cml0dGVuIHRvIENPVyBpbm9kZQo+PiAgICBmdHJ1bmNhdGUo
MTAwMDAwKSAgICAgICAgICAgICAgICAgICAgICBmcmVlcyBjb21taXR0ZWQgYmxvY2tzIDI1Li4x
MjcKPj4gICAgaW9jdGwoRjJGU19JT0NfQUJPUlRfQVRPTUlDX1dSSVRFKQo+Pgo+PiAgICBBZnRl
ciB0aGUgYWJvcnQsIDEwMyBvZiAxMjggYmxvY2tzIG9mIHRoZSBvcmlnaW5hbCBmaWxlIGFyZSB6
ZXJvZXMsCj4+ICAgIHcvIDRLQiBibG9ja3MuCj4+Cj4+IFNRTGl0ZSwgdGhlIG1ham9yIHVzZXIg
b2YgYXRvbWljIHdyaXRlLCBuZXZlciBzaHJpbmtzIHRoZSBkYXRhYmFzZSBmaWxlCj4+IGluIGFu
IGF0b21pYyB3cml0ZSwgaXQgb25seSBzaHJpbmtzIGl0IGFmdGVyIGNvbW1pdC4gU28gbGV0J3Mg
cmV0dXJuCj4+IC1FT1BOT1RTVVBQIGZvciBzaHJpbmtpbmcgYW4gYXRvbWljIGZpbGUsIGFzIGNv
bW1pdCAwNmRmZTRhN2ViNjkgKCJmMmZzOgo+PiBkaXNhbGxvdyBtbWFwIHdyaXRlIGFuZCBkYXRh
LW1vZGlmeWluZyBmYWxsb2NhdGUgb24gYXRvbWljIGZpbGVzIikgZG9lcwo+PiBmb3IgRkFMTE9D
X0ZMX1BVTkNIX0hPTEUgYW5kIEZBTExPQ19GTF9DT0xMQVBTRV9SQU5HRSwgYW5kIHNraXAKPj4g
ZjJmc190cnVuY2F0ZSgpIHdoZW4gdHJ1bmNhdGluZyBpdCB0byBpdHMgY3VycmVudCBzaXplLiBF
eHRlbmRpbmcgYW4KPj4gYXRvbWljIGZpbGUgaXMgc3RpbGwgYWxsb3dlZC4gVGhlbiBmdHJ1bmNh
dGUoKSByZXR1cm5zIC1FT1BOT1RTVVBQIGluIDEuLAo+PiBhbmQgdGhlIG9yaWdpbmFsIGRhdGEg
aXMgaW50YWN0IGluIGJvdGggY2FzZXMuCj4+Cj4+IEZpeGVzOiAzZGIxZGUwZTU4MmMgKCJmMmZz
OiBjaGFuZ2UgdGhlIGN1cnJlbnQgYXRvbWljIHdyaXRlIHdheSIpCj4+IEZpeGVzOiA0MWU4Zjg1
YTc1ZmMgKCJmMmZzOiBpbnRyb2R1Y2UgRjJGU19JT0NfU1RBUlRfQVRPTUlDX1JFUExBQ0UiKQo+
PiBDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZwo+PiBSZXZpZXdlZC1ieTogRGFlaG8gSmVvbmcg
PGRhZWhvamVvbmdAZ29vZ2xlLmNvbT4KPj4gU2lnbmVkLW9mZi1ieTogQ2hhbyBZdSA8Y2hhb0Br
ZXJuZWwub3JnPgo+PiAtLS0KPj4gdjI6Cj4+IC0gYWRkIFJWQiB0YWcgb2YgRGFlaG8uCj4+ICBm
cy9mMmZzL2ZpbGUuYyB8IDE1ICsrKysrKysrKysrKysrLQo+PiAgMSBmaWxlIGNoYW5nZWQsIDE0
IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKPj4KPj4gZGlmZiAtLWdpdCBhL2ZzL2YyZnMv
ZmlsZS5jIGIvZnMvZjJmcy9maWxlLmMKPj4gaW5kZXggNWFkNzcyYTQxZjliLi5mY2YzMjZlM2Qx
OWIgMTAwNjQ0Cj4+IC0tLSBhL2ZzL2YyZnMvZmlsZS5jCj4+ICsrKyBiL2ZzL2YyZnMvZmlsZS5j
Cj4+IEBAIC0xMjc5LDYgKzEyNzksMTQgQEAgaW50IGYyZnNfc2V0YXR0cihjb25zdCBzdHJ1Y3Qg
bW50X2lkbWFwICppZG1hcCwgc3RydWN0IGRlbnRyeSAqZGVudHJ5LAo+PiAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIEYyRlNfQkxLX1RPX0JZVEVTKHNiaSwgQ0FQX0JMS1NfUEVSX1NF
QyhzYmkpKSkpCj4+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgcmV0dXJuIC1FSU5W
QUw7Cj4+ICAgICAgICAgICAgICAgICB9Cj4+ICsKPj4gKyAgICAgICAgICAgICAgIC8qCj4+ICsg
ICAgICAgICAgICAgICAgKiBTaHJpbmtpbmcgYW4gYXRvbWljIGZpbGUgd291bGQgY2hhbmdlIHRo
ZSBvcmlnaW5hbCBpbm9kZSwKPj4gKyAgICAgICAgICAgICAgICAqIHdoaWNoIGNhbid0IGJlIHJv
bGxlZCBiYWNrIGJ5IGFib3J0LCBhcyBmb3IgZmFsbG9jYXRlKCkuCj4+ICsgICAgICAgICAgICAg
ICAgKi8KPj4gKyAgICAgICAgICAgICAgIGlmIChmMmZzX2lzX2F0b21pY19maWxlKGlub2RlKSAm
Jgo+PiArICAgICAgICAgICAgICAgICAgIGF0dHItPmlhX3NpemUgPCBpX3NpemVfcmVhZChpbm9k
ZSkpCj4+ICsgICAgICAgICAgICAgICAgICAgICAgIHJldHVybiAtRU9QTk9UU1VQUDsKPj4gICAg
ICAgICB9Cj4+Cj4+ICAgICAgICAgaWYgKGlzX3F1b3RhX21vZGlmaWNhdGlvbihpZG1hcCwgaW5v
ZGUsIGF0dHIpKSB7Cj4+IEBAIC0xMzM4LDcgKzEzNDYsMTIgQEAgaW50IGYyZnNfc2V0YXR0cihj
b25zdCBzdHJ1Y3QgbW50X2lkbWFwICppZG1hcCwgc3RydWN0IGRlbnRyeSAqZGVudHJ5LAo+PiAg
ICAgICAgICAgICAgICAgfQo+PiAgICAgICAgICAgICAgICAgdHJ1bmNhdGVfc2V0c2l6ZShpbm9k
ZSwgYXR0ci0+aWFfc2l6ZSk7Cj4+Cj4+IC0gICAgICAgICAgICAgICBpZiAoYXR0ci0+aWFfc2l6
ZSA8PSBvbGRfc2l6ZSkKPj4gKyAgICAgICAgICAgICAgIC8qCj4+ICsgICAgICAgICAgICAgICAg
KiBOb3RoaW5nIHRvIHRydW5jYXRlIGZvciBhbiBhdG9taWMgZmlsZSB3LyB0aGUgc2FtZSBzaXpl
LCBhbmQKPj4gKyAgICAgICAgICAgICAgICAqIGYyZnNfdHJ1bmNhdGUoKSB3b3VsZCBjaGFuZ2Ug
dGhlIG9yaWdpbmFsIGlub2RlLgo+PiArICAgICAgICAgICAgICAgICovCj4+ICsgICAgICAgICAg
ICAgICBpZiAoYXR0ci0+aWFfc2l6ZSA8IG9sZF9zaXplIHx8Cj4+ICsgICAgICAgICAgICAgICAg
ICAgKGF0dHItPmlhX3NpemUgPT0gb2xkX3NpemUgJiYgIWYyZnNfaXNfYXRvbWljX2ZpbGUoaW5v
ZGUpKSkKPj4gICAgICAgICAgICAgICAgICAgICAgICAgZXJyID0gZjJmc190cnVuY2F0ZShpbm9k
ZSk7Cj4+ICAgICAgICAgICAgICAgICAvKgo+PiAgICAgICAgICAgICAgICAgICogZG8gbm90IHRy
aW0gYWxsIGJsb2NrcyBhZnRlciBpX3NpemUgaWYgdGFyZ2V0IHNpemUgaXMKPj4gLS0KPj4gMi40
OS4wCj4+Cj4+Cj4gCj4gSGkgQ2hhbywKPiAKPiBkZXYtdGVzdCBoYXMgImYyZnM6IGRpc2FsbG93
IHNpemUtY2hhbmdpbmcgdHJ1bmNhdGlvbiBvbiBhdG9taWMgZmlsZXMiCj4gKGFiOTVkNDljODE4
OCkgbm93LCB3aGljaCByZWplY3RzIGFueSBBVFRSX1NJWkUgb24gYW4gYXRvbWljIGZpbGUgaW4K
PiBmMmZzX3NldGF0dHIoKToKPiAKPiBJdCBjb21lcyBiZWZvcmUgdGhpcyBjaGVjaywgc28gb24g
ZGV2LXRlc3QgbmVpdGhlciBodW5rIG9mIHRoaXMgcGF0Y2gKPiBjYW4gYmUgcmVhY2hlZCwgYW5k
IGV4dGVuZGluZyBpcyByZWplY3RlZCBhcyB3ZWxsLgo+IAo+IFlvdSBtZW50aW9uZWQgdGhhdCBT
UUxpdGUgZXh0ZW5kcyB0aGUgZmlsZSB2aWEgdHJ1bmNhdGUgZHVyaW5nIHRoZQo+IGNvbW1pdCBw
aGFzZS4gSWYgc28sIGFiOTVkNDljODE4OCBicmVha3MgaXQgYW5kIHNob3VsZCBiZSByZXBsYWNl
ZCBieQo+IHRoaXMgcGF0Y2guIElmIG5vdCwgdGhpcyBwYXRjaCBpcyBub3QgbmVlZGVkLiBXaGlj
aCBvbmUgc2hvdWxkIHdlIGtlZXA/CgpIaSBEYWVobywKClRoYW5rcyBmb3IgeW91ciByZW1pbmRl
ci4KCkkgZmVlbCB3ZSdkIGJldHRlciBrZWVwIHRoaXMgb25lIGluc3RlYWQgb2YgYWI5NWQ0OWM4
MTg4IGluIGRldi10ZXN0LCBob3cKZG8geW91IHRoaW5rPwoKVGhhbmtzLAoKPiAKPiBUaGFua3Ms
Cj4gCj4+Cj4+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
Cj4+IExpbnV4LWYyZnMtZGV2ZWwgbWFpbGluZyBsaXN0Cj4+IExpbnV4LWYyZnMtZGV2ZWxAbGlz
dHMuc291cmNlZm9yZ2UubmV0Cj4+IGh0dHBzOi8vbGlzdHMuc291cmNlZm9yZ2UubmV0L2xpc3Rz
L2xpc3RpbmZvL2xpbnV4LWYyZnMtZGV2ZWwKCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KTGludXgtZjJmcy1kZXZlbCBtYWlsaW5nIGxpc3QKTGludXgt
ZjJmcy1kZXZlbEBsaXN0cy5zb3VyY2Vmb3JnZS5uZXQKaHR0cHM6Ly9saXN0cy5zb3VyY2Vmb3Jn
ZS5uZXQvbGlzdHMvbGlzdGluZm8vbGludXgtZjJmcy1kZXZlbAo=
