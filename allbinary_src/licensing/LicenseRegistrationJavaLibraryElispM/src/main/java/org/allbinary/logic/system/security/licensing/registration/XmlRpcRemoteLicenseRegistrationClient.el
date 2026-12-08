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
;;;; package org.allbinary.logic.system.security.licensing.registration

(defclass XmlRpcRemoteLicenseRegistrationClient (XmlRpcAbeClient)
  ((f_logUtil :initform nil)
   (f_PAGE :initform nil)))

    
(defun XmlRpcRemoteLicenseRegistrationClient.jnew_1 (l_clientInfo)
  (let ((this (make-instance 'XmlRpcRemoteLicenseRegistrationClient)))
    (XmlRpcRemoteLicenseRegistrationClient.jinit_1 this l_clientInfo)
    this))

(defun XmlRpcRemoteLicenseRegistrationClient.jinit_1 (this l_clientInfo)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "XmlRpcAbeClient" 2 this l_clientInfo "LicenseRegistrationServer.process")
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_PAGE) "licenseregistrationserverssl.php") nil)
        (jm_setServer_1 this 0)))
  this)

    
(unless (fboundp 'jm_get_2) (cl-defgeneric jm_get_2 (this p1 p2)))
(cl-defmethod jm_get_2 ((this XmlRpcRemoteLicenseRegistrationClient) l_anyType l_cryptInterface)
  (let (l_server l_stringBuffer l_param l_serverUrl l_index l_xmlRpcClient l_hashtable l_result)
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
            (setf l_serverUrl (jm_getLicenseServer_1 (jm_getClientInfo_0 this) (jm_getServer_0 this)))
            (setf l_index (JR.lastIndexOf l_serverUrl "/"))
            (setf l_serverUrl (JR.concat (JR.substring l_serverUrl 0 (JR.i32 (+ l_index 1))) (JR.lexicalField this 'f_PAGE)))
            (setf l_xmlRpcClient (XmlRpcClient.jnew_1 l_serverUrl))
            (jm_setClient_1 this l_xmlRpcClient)
            (jm_setBasicAuthentication_2 l_xmlRpcClient (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
            (setf l_hashtable l_anyType)
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.str (JR.lexicalField this 'f_CLIENT_INFO)) (jm_toString_0 l_hashtable)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET))
            (jm_add_1 l_param l_hashtable)
            (setf l_result (jm_executeWithCrypt_3 l_xmlRpcClient (jm_getRemoteMethod_0 this) l_param l_cryptInterface))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.str (JR.lexicalField this 'f_RESULT)) (JR.toString l_result)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET))
            (setf (XmlRpcAbeClient.jstatic_isOnline) t)
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (IOException ))) (let ((l_e (JR.caught jcaught)))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.str (JR.lexicalField this 'f_TRYING_OTHER_SERVERS)) (jm_getStackTrace_1 (ExceptionUtil.jm_getInstance_0) l_e)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET))
            (if (not (jm_startsWith_1 (jm_getMessage_0 l_e) (JR.lexicalField this 'f_HOST_NOT_RESOLVED)))
                (progn
                (cl-return-from jreturn (jm_tryAnother_1 this l_anyType)))
                (progn
                (JR.throw (JR.newException "Exception" (JR.lexicalField this 'f_HOST_NOT_RESOLVED_MSG)))))))
 ((JR.catchMatches jcaught (quote (XmlRpcException ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.lexicalField this 'f_SERVER_REPORTED_ERROR) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET) l_e)
            (cl-return-from jreturn (jm_tryAnother_1 this l_anyType))))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.lexicalField this 'f_UNKNOWN_ERROR) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET) l_e)
            (cl-return-from jreturn (jm_tryAnother_1 this l_anyType)))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "XmlRpcRemoteLicenseRegistrationClient" "XmlRpcAbeClient")


(JR.classPackage "XmlRpcRemoteLicenseRegistrationClient" "org.allbinary.logic.system.security.licensing.registration")

