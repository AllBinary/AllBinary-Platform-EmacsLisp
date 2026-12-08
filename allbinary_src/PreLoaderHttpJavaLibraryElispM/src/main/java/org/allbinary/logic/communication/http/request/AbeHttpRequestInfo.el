;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.logic.communication.http.request

(defclass AbeHttpRequestInfo (JObject)
  ((f_NAME :initform nil)
   (f_abeHttpRequestInfoData :initform nil)
   (f_commonSeps :initform nil)
   (f_httpUserAgent :initform nil)
   (f_remoteAddress :initform nil)
   (f_remoteHost :initform nil)
   (f_remoteHostByAddr :initform nil)
   (f_remotePort :initform nil)
   (f_requestedFilePath :initform nil)))

    
(defun AbeHttpRequestInfo.jnew_1 (l_hashMap)
  (let ((this (make-instance 'AbeHttpRequestInfo)))
    (AbeHttpRequestInfo.jinit_1 this l_hashMap)
    this))

(defun AbeHttpRequestInfo.jinit_1 (this l_hashMap)
  (JR.overload (list
    (list (function AbeHttpRequestInfo.jinit_1__1) (list "?" "L:HashMap"))
    (list (function AbeHttpRequestInfo.jinit_1__2) (list "?" "L:HttpServletRequest"))) this l_hashMap))

(defun AbeHttpRequestInfo.jinit_1__1 (this l_hashMap)
    (setf (slot-value this 'f_NAME) "AbeHttpRequestInfo")
    (setf (slot-value this 'f_abeHttpRequestInfoData) (AbeHttpRequestInfoData.jm_getInstance_0))
    (setf (slot-value this 'f_commonSeps) (CommonSeps.jm_getInstance_0))
    
    
    
    
    
    
  (let (l_stringUtil)
    (cl-block jreturn
        (setf l_stringUtil (StringUtil.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_httpUserAgent) (jm_getNonNull_1 l_stringUtil (jm_get_1 l_hashMap (slot-value (JR.lexicalField this 'f_abeHttpRequestInfoData) 'f_HTTP_USER_AGENT))))
        (setf (JR.lexicalField this 'f_remoteAddress) (jm_getNonNull_1 l_stringUtil (jm_get_1 l_hashMap (slot-value (JR.lexicalField this 'f_abeHttpRequestInfoData) 'f_REMOTE_ADDRESS))))
        (setf (JR.lexicalField this 'f_remoteHost) (jm_getNonNull_1 l_stringUtil (jm_get_1 l_hashMap (slot-value (JR.lexicalField this 'f_abeHttpRequestInfoData) 'f_REMOTE_HOST))))
        (setf (JR.lexicalField this 'f_remoteHostByAddr) (jm_getNonNull_1 l_stringUtil (jm_get_1 l_hashMap (slot-value (JR.lexicalField this 'f_abeHttpRequestInfoData) 'f_REMOTE_HOST_BY_ADDRESS))))
        (setf (JR.lexicalField this 'f_remotePort) (jm_getNonNull_1 l_stringUtil (jm_get_1 l_hashMap (slot-value (JR.lexicalField this 'f_abeHttpRequestInfoData) 'f_REMOTE_PORT))))
        (setf (JR.lexicalField this 'f_requestedFilePath) (jm_getNonNull_1 l_stringUtil (jm_get_1 l_hashMap (slot-value (JR.lexicalField this 'f_abeHttpRequestInfoData) 'f_REQUEST_FILE_PATH))))))
  this)

    
(defun AbeHttpRequestInfo.jinit_1__2 (this l_httpServletRequest)
    (setf (slot-value this 'f_NAME) "AbeHttpRequestInfo")
    (setf (slot-value this 'f_abeHttpRequestInfoData) (AbeHttpRequestInfoData.jm_getInstance_0))
    (setf (slot-value this 'f_commonSeps) (CommonSeps.jm_getInstance_0))
    
    
    
    
    
    
  (let (l_stringUtil l_enumuration l_key l_value)
    (cl-block jreturn
        (setf l_stringUtil (StringUtil.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_httpUserAgent) (slot-value l_stringUtil 'f_EMPTY_STRING))
        (setf l_enumuration (jm_getHeaderNames_0 l_httpServletRequest))
        (cl-block jbreak (while (jm_hasMoreElements_0 l_enumuration)
                (cl-block jcontinue
            (setf l_key (jm_nextElement_0 l_enumuration))
            (setf l_value (jm_getHeader_1 l_httpServletRequest l_key))
            (if (>= (JR.indexOf l_key "user") 0)
                (progn
                (setf (JR.lexicalField this 'f_httpUserAgent) (JR.concat (JR.concat (JR.concat "key: " l_key) " value: ") l_value)))))))
        (setf (JR.lexicalField this 'f_remoteHostByAddr) (slot-value l_stringUtil 'f_EMPTY_STRING))
        (setf (JR.lexicalField this 'f_remoteAddress) (jm_getRemoteAddr_0 l_httpServletRequest))
        (setf (JR.lexicalField this 'f_remoteHost) (jm_getRemoteHost_0 l_httpServletRequest))
        (setf (JR.lexicalField this 'f_requestedFilePath) (jm_getServletPath_0 l_httpServletRequest))
        (setf (JR.lexicalField this 'f_remotePort) (JR.str (jm_getRemotePort_0 l_httpServletRequest)))))
  this)

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this AbeHttpRequestInfo))
  (let (l_hashMap)
    (cl-block jreturn
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_hashMap (slot-value (JR.lexicalField this 'f_abeHttpRequestInfoData) 'f_HTTP_USER_AGENT) (JR.lexicalField this 'f_httpUserAgent))
        (jm_put_2 l_hashMap (slot-value (JR.lexicalField this 'f_abeHttpRequestInfoData) 'f_REMOTE_ADDRESS) (JR.lexicalField this 'f_remoteAddress))
        (jm_put_2 l_hashMap (slot-value (JR.lexicalField this 'f_abeHttpRequestInfoData) 'f_REMOTE_HOST) (JR.lexicalField this 'f_remoteHost))
        (jm_put_2 l_hashMap (slot-value (JR.lexicalField this 'f_abeHttpRequestInfoData) 'f_REMOTE_HOST_BY_ADDRESS) (JR.lexicalField this 'f_remoteHostByAddr))
        (jm_put_2 l_hashMap (slot-value (JR.lexicalField this 'f_abeHttpRequestInfoData) 'f_REMOTE_PORT) (JR.lexicalField this 'f_remotePort))
        (jm_put_2 l_hashMap (slot-value (JR.lexicalField this 'f_abeHttpRequestInfoData) 'f_REQUEST_FILE_PATH) (JR.lexicalField this 'f_requestedFilePath))
        (cl-return-from jreturn l_hashMap))))

    
(unless (fboundp 'jm_toVector_0) (cl-defgeneric jm_toVector_0 (this)))
(cl-defmethod jm_toVector_0 ((this AbeHttpRequestInfo))
  (let (l_vector)
    (cl-block jreturn
        (setf l_vector (BasicArrayListD.jnew_0))
        (jm_add_1 l_vector (JR.lexicalField this 'f_httpUserAgent))
        (jm_add_1 l_vector (JR.lexicalField this 'f_remoteAddress))
        (jm_add_1 l_vector (JR.lexicalField this 'f_remoteHost))
        (jm_add_1 l_vector (JR.lexicalField this 'f_remoteHostByAddr))
        (jm_add_1 l_vector (JR.lexicalField this 'f_remotePort))
        (jm_add_1 l_vector (JR.lexicalField this 'f_requestedFilePath))
        (cl-return-from jreturn l_vector))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this AbeHttpRequestInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.lexicalField this 'f_NAME)) (slot-value (JR.lexicalField this 'f_commonSeps) 'f_COLON_SEP)) (slot-value (JR.lexicalField this 'f_abeHttpRequestInfoData) 'f_HTTP_USER_AGENT)) (slot-value (JR.lexicalField this 'f_commonSeps) 'f_COLON_SEP)) (JR.lexicalField this 'f_httpUserAgent)) (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE)) (slot-value (JR.lexicalField this 'f_abeHttpRequestInfoData) 'f_REMOTE_ADDRESS)) (slot-value (JR.lexicalField this 'f_commonSeps) 'f_COLON_SEP)) (JR.lexicalField this 'f_remoteAddress)) (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE)) (slot-value (JR.lexicalField this 'f_abeHttpRequestInfoData) 'f_REMOTE_HOST)) (slot-value (JR.lexicalField this 'f_commonSeps) 'f_COLON_SEP)) (JR.lexicalField this 'f_remoteHost)) (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE)) (slot-value (JR.lexicalField this 'f_abeHttpRequestInfoData) 'f_REMOTE_HOST_BY_ADDRESS)) (slot-value (JR.lexicalField this 'f_commonSeps) 'f_COLON_SEP)) (JR.lexicalField this 'f_remoteHostByAddr)) (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE)) (slot-value (JR.lexicalField this 'f_abeHttpRequestInfoData) 'f_REMOTE_PORT)) (slot-value (JR.lexicalField this 'f_commonSeps) 'f_COLON_SEP)) (JR.lexicalField this 'f_remotePort)) (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE)) (slot-value (JR.lexicalField this 'f_abeHttpRequestInfoData) 'f_REQUEST_FILE_PATH)) (slot-value (JR.lexicalField this 'f_commonSeps) 'f_COLON_SEP)) (JR.lexicalField this 'f_requestedFilePath)))))))


(JR.classPackage "AbeHttpRequestInfo" "org.allbinary.logic.communication.http.request")

