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
;;;; package org.allbinary.logic.communication.xmlrpc

(defclass XmlRpcAbeClient (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_remoteMethod :initform nil)
   (f_clientInfo :initform nil)
   (f_client :initform nil)
   (f_server :initform 0)
   (f_start :initform 0)
   (f_maxServers :initform 0)
   (f_isDone :initform nil)
   (f_START_SERVER :initform nil)
   (f_TRYING :initform nil)
   (f_SEP :initform nil)
   (f_CLIENT_INFO :initform nil)
   (f_RESULT :initform nil)
   (f_INVALID :initform nil)
   (f_EXCEPTION_IN_CLIENT :initform nil)
   (f_SERVER_REPORTED_ERROR :initform nil)
   (f_UNKNOWN_ERROR :initform nil)
   (f_TRYING_OTHER_SERVERS :initform nil)
   (f_HOST_NOT_RESOLVED_MSG :initform nil)
   (f_HOST_NOT_RESOLVED :initform nil)
   (f_myRandomFactory :initform nil)))

(defvar XmlRpcAbeClient.jcell_isOnline :jnone)
(defun XmlRpcAbeClient.jstatic_isOnline ()
  (when (eq XmlRpcAbeClient.jcell_isOnline :jnone) (setq XmlRpcAbeClient.jcell_isOnline nil) (setq XmlRpcAbeClient.jcell_isOnline t))
  XmlRpcAbeClient.jcell_isOnline)
(defun XmlRpcAbeClient.jset_isOnline (value) (setq XmlRpcAbeClient.jcell_isOnline value))
(gv-define-simple-setter XmlRpcAbeClient.jstatic_isOnline XmlRpcAbeClient.jset_isOnline)

    
(defun XmlRpcAbeClient.jnew_2 (l_clientInfo l_remoteMethod)
  (let ((this (make-instance 'XmlRpcAbeClient)))
    (XmlRpcAbeClient.jinit_2 this l_clientInfo l_remoteMethod)
    this))

(defun XmlRpcAbeClient.jinit_2 (this l_clientInfo l_remoteMethod)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    (setf (slot-value this 'f_client) (NullXmlRpcHandler.jstatic_NULL_XML_RPC_HANDLER))
    
    
    
    
    (setf (slot-value this 'f_START_SERVER) "Start With Server #")
    (setf (slot-value this 'f_TRYING) "Trying Server #")
    (setf (slot-value this 'f_SEP) (slot-value (CommonLabels.jm_getInstance_0) 'f_COLON_SEP))
    (setf (slot-value this 'f_CLIENT_INFO) (JR.unescape "Client Info: \\n"))
    (setf (slot-value this 'f_RESULT) (JR.concat (slot-value (CommonLabels.jm_getInstance_0) 'f_RESULT_) (slot-value (CommonSeps.jm_getInstance_0) 'f_NEW_LINE)))
    (setf (slot-value this 'f_INVALID) "License data is Invalid Trying Other Servers")
    (setf (slot-value this 'f_EXCEPTION_IN_CLIENT) "Exception in client")
    (setf (slot-value this 'f_SERVER_REPORTED_ERROR) "Server reported error")
    (setf (slot-value this 'f_UNKNOWN_ERROR) "Unknown License Retrieval Failure")
    (setf (slot-value this 'f_TRYING_OTHER_SERVERS) "IOException Trying Other Servers")
    (setf (slot-value this 'f_HOST_NOT_RESOLVED_MSG) "Not Trying Again Since Host Unresolved")
    (setf (slot-value this 'f_HOST_NOT_RESOLVED) "Host is unresolved")
    (setf (slot-value this 'f_myRandomFactory) (MyRandomFactory.jm_getInstance_0))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_remoteMethod) l_remoteMethod)
        (setf (JR.lexicalField this 'f_clientInfo) l_clientInfo)
        (if (> (jm_getNumberOfLicenseServers_0 l_clientInfo) 1)
            (progn
            (setf (JR.lexicalField this 'f_maxServers) (JR.i32 (- (jm_getNumberOfLicenseServers_0 l_clientInfo) 2)))
            (setf (JR.lexicalField this 'f_start) (JR.i32 (+ (jm_getAbsoluteNextInt_1 (JR.lexicalField this 'f_myRandomFactory) (JR.lexicalField this 'f_maxServers)) 1))))
            (if (= (jm_getNumberOfLicenseServers_0 l_clientInfo) 1)
            (progn
            (setf (JR.lexicalField this 'f_maxServers) 0)
            (setf (JR.lexicalField this 'f_start) 0))))
        (setf (JR.lexicalField this 'f_isDone) nil)
        (setf (JR.lexicalField this 'f_server) (JR.lexicalField this 'f_start))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_START_SERVER))
        (jm_appendint_1 l_stringBuffer (jm_getServer_0 this))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_SEP))
        (jm_append_1 l_stringBuffer (jm_getLicenseServer_1 l_clientInfo (jm_getServer_0 this)))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
  this)

    
(unless (fboundp 'jm_get_1) (cl-defgeneric jm_get_1 (this p1)))
(cl-defmethod jm_get_1 ((this XmlRpcAbeClient) l_anyType)
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED) this)
        (cl-return-from jreturn (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))))

    
(unless (fboundp 'jm_tryAnother_1) (cl-defgeneric jm_tryAnother_1 (this p1)))
(cl-defmethod jm_tryAnother_1 ((this XmlRpcAbeClient) l_anyType)
  (let ()
    (cl-block jreturn
        (if (< (jm_getServer_0 this) (jm_getMaxServers_0 this))
            (progn
            (jm_setServer_1 this (JR.i32 (+ (jm_getServer_0 this) 1))))
            (progn
            (jm_setServer_1 this 0)))
        (if (and (/= (jm_getServer_0 this) (jm_getStart_0 this)) (not (jm_isIsDone_0 this)))
            (progn
            (cl-return-from jreturn (jm_get_1 this l_anyType)))
            (progn
            (jm_setIsDone_1 this t)))
        (JR.throw (JR.newException "Exception" "Tried All Servers But Still Failed")))))

    
(unless (fboundp 'jm_getClientInfo_0) (cl-defgeneric jm_getClientInfo_0 (this)))
(cl-defmethod jm_getClientInfo_0 ((this XmlRpcAbeClient))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_clientInfo)))))

    
(unless (fboundp 'jm_getClient_0) (cl-defgeneric jm_getClient_0 (this)))
(cl-defmethod jm_getClient_0 ((this XmlRpcAbeClient))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_client)))))

    
(unless (fboundp 'jm_setClient_1) (cl-defgeneric jm_setClient_1 (this p1)))
(cl-defmethod jm_setClient_1 ((this XmlRpcAbeClient) l_client)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_client) l_client))))

    
(unless (fboundp 'jm_getServer_0) (cl-defgeneric jm_getServer_0 (this)))
(cl-defmethod jm_getServer_0 ((this XmlRpcAbeClient))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_server)))))

    
(unless (fboundp 'jm_setServer_1) (cl-defgeneric jm_setServer_1 (this p1)))
(cl-defmethod jm_setServer_1 ((this XmlRpcAbeClient) l_server)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_server) l_server))))

    
(unless (fboundp 'jm_getStart_0) (cl-defgeneric jm_getStart_0 (this)))
(cl-defmethod jm_getStart_0 ((this XmlRpcAbeClient))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_start)))))

    
(unless (fboundp 'jm_setStart_1) (cl-defgeneric jm_setStart_1 (this p1)))
(cl-defmethod jm_setStart_1 ((this XmlRpcAbeClient) l_start)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_start) l_start))))

    
(unless (fboundp 'jm_getMaxServers_0) (cl-defgeneric jm_getMaxServers_0 (this)))
(cl-defmethod jm_getMaxServers_0 ((this XmlRpcAbeClient))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_maxServers)))))

    
(unless (fboundp 'jm_setMaxServers_1) (cl-defgeneric jm_setMaxServers_1 (this p1)))
(cl-defmethod jm_setMaxServers_1 ((this XmlRpcAbeClient) l_maxServers)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_maxServers) l_maxServers))))

    
(unless (fboundp 'jm_isIsDone_0) (cl-defgeneric jm_isIsDone_0 (this)))
(cl-defmethod jm_isIsDone_0 ((this XmlRpcAbeClient))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_isDone)))))

    
(unless (fboundp 'jm_setIsDone_1) (cl-defgeneric jm_setIsDone_1 (this p1)))
(cl-defmethod jm_setIsDone_1 ((this XmlRpcAbeClient) l_isDone)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_isDone) l_isDone))))

    
(unless (fboundp 'jm_getRemoteMethod_0) (cl-defgeneric jm_getRemoteMethod_0 (this)))
(cl-defmethod jm_getRemoteMethod_0 ((this XmlRpcAbeClient))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_remoteMethod)))))


(JR.classPackage "XmlRpcAbeClient" "org.allbinary.logic.communication.xmlrpc")

