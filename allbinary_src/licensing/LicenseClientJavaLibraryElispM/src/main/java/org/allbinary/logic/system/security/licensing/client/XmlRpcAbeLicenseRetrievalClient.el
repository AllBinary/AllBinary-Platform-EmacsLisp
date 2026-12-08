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
;;;; package org.allbinary.logic.system.security.licensing.client

(defclass XmlRpcAbeLicenseRetrievalClient (XmlRpcAbeClient)
  ((f_logUtil :initform nil)))

    
(defun XmlRpcAbeLicenseRetrievalClient.jnew_1 (l_clientInfo)
  (let ((this (make-instance 'XmlRpcAbeLicenseRetrievalClient)))
    (XmlRpcAbeLicenseRetrievalClient.jinit_1 this l_clientInfo)
    this))

(defun XmlRpcAbeLicenseRetrievalClient.jinit_1 (this l_clientInfo)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "XmlRpcAbeClient" 2 this l_clientInfo "LicServ.getLicense")
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_get_2) (cl-defgeneric jm_get_2 (this p1 p2)))
(cl-defmethod jm_get_2 ((this XmlRpcAbeLicenseRetrievalClient) l_anyType l_cryptInterface)
  (let (l_server l_stringBuffer l_param l_xmlRpcClient l_hashtable l_result l_resultHashtable l_abeLicenseInterface)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_server (jm_getLicenseServer_1 (jm_getClientInfo_0 this) (jm_getServer_0 this)))
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_TRYING))
            (jm_appendint_1 l_stringBuffer (jm_getServer_0 this))
            (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_SEP))
            (jm_append_1 l_stringBuffer l_server)
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (CommonLabels.jm_getInstance_0) 'f_START_LABEL) (jm_toString_0 l_stringBuffer)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET))
            (setf l_param (BasicArrayListD.jnew_0))
            (setf l_xmlRpcClient (XmlRpcClient.jnew_1 l_server))
            (jm_setClient_1 this l_xmlRpcClient)
            (jm_setBasicAuthentication_2 l_xmlRpcClient (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
            (setf l_hashtable (jm_toHashtable_0 (jm_getClientInfo_0 this)))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.str (JR.lexicalField this 'f_CLIENT_INFO)) (jm_toString_0 l_hashtable)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET))
            (jm_add_1 l_param l_hashtable)
            (setf l_result (jm_executeWithCrypt_3 l_xmlRpcClient (jm_getRemoteMethod_0 this) l_param l_cryptInterface))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.str (JR.lexicalField this 'f_RESULT)) (JR.toString l_result)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET))
            (setf l_resultHashtable l_result)
            (if (not (AbeClientLicense.jm_hasRequiredKeys_1 l_resultHashtable))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.lexicalField this 'f_INVALID) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET))
                (cl-return-from jreturn (jm_tryAnother_1 this l_anyType))))
            (setf l_abeLicenseInterface (AbeClientLicense.jnew_1 l_resultHashtable))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) (jm_toString_0 l_stringBuffer)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET))
            (setf (XmlRpcAbeClient.jstatic_isOnline) t)
            (cl-return-from jreturn l_abeLicenseInterface)) (error (cond
 ((JR.catchMatches jcaught (quote (IOException ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.lexicalField this 'f_EXCEPTION_IN_CLIENT) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET) l_e)
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.str (JR.lexicalField this 'f_TRYING_OTHER_SERVERS)) (jm_getStackTrace_1 (ExceptionUtil.jm_getInstance_0) l_e)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET))
            (if (not (jm_startsWith_1 (jm_getMessage_0 l_e) (JR.lexicalField this 'f_HOST_NOT_RESOLVED)))
                (progn
                (cl-return-from jreturn (jm_tryAnother_1 this l_anyType)))
                (progn
                (setf (XmlRpcAbeClient.jstatic_isOnline) nil)
                (JR.throw (JR.newException "Exception" (JR.lexicalField this 'f_HOST_NOT_RESOLVED_MSG)))))))
 ((JR.catchMatches jcaught (quote (XmlRpcException ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.lexicalField this 'f_SERVER_REPORTED_ERROR) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET) l_e)
            (cl-return-from jreturn (jm_tryAnother_1 this l_anyType))))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.lexicalField this 'f_UNKNOWN_ERROR) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET) l_e)
            (cl-return-from jreturn (jm_tryAnother_1 this l_anyType)))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "XmlRpcAbeLicenseRetrievalClient" "XmlRpcAbeClient")


(JR.classPackage "XmlRpcAbeLicenseRetrievalClient" "org.allbinary.logic.system.security.licensing.client")

