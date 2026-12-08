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
;;;; package org.allbinary.logic.communication.log

(defclass XmlRpcRemoteLogClient (XmlRpcAbeClient)
  ((f_noCrypt :initform nil)))

    
(defun XmlRpcRemoteLogClient.jnew_1 (l_clientInfo)
  (let ((this (make-instance 'XmlRpcRemoteLogClient)))
    (XmlRpcRemoteLogClient.jinit_1 this l_clientInfo)
    this))

(defun XmlRpcRemoteLogClient.jinit_1 (this l_clientInfo)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "XmlRpcAbeClient" 2 this l_clientInfo "SSLLogServ.logUtil")
    (setf (slot-value this 'f_noCrypt) (NoCrypt.jnew_0)) nil)))
  this)

    
(unless (fboundp 'jm_get_1) (cl-defgeneric jm_get_1 (this p1)))
(cl-defmethod jm_get_1 ((this XmlRpcRemoteLogClient) l_anyType)
  (let (l_param l_serverUrl l_index l_xmlRpcClient l_hashtable l_result)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_param (BasicArrayListD.jnew_0))
            (setf l_serverUrl (jm_getLicenseServer_1 (jm_getClientInfo_0 this) (jm_getServer_0 this)))
            (setf l_index (JR.lastIndexOf l_serverUrl "/"))
            (setf l_serverUrl (JR.concat (JR.substring l_serverUrl 0 (JR.i32 (+ l_index 1))) "logservssl.php"))
            (setf l_xmlRpcClient (XmlRpcClient.jnew_1 l_serverUrl))
            (jm_setClient_1 this l_xmlRpcClient)
            (jm_setBasicAuthentication_2 l_xmlRpcClient (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
            (setf l_hashtable l_anyType)
            (jm_add_1 l_param l_hashtable)
            (setf l_result (jm_executeWithCrypt_3 l_xmlRpcClient (jm_getRemoteMethod_0 this) l_param (JR.lexicalField this 'f_noCrypt)))
            (JR.println (JR.concat (JR.concat (slot-value (CommonLabels.jm_getInstance_0) 'f_RESULT_) (slot-value (CommonSeps.jm_getInstance_0) 'f_NEW_LINE)) (JR.toString l_result)))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (IOException ))) (let ((l_e (JR.caught jcaught)))
            (JR.println "IOException Trying Other Servers")
            (if (not (jm_startsWith_1 (jm_getMessage_0 l_e) (JR.lexicalField this 'f_HOST_NOT_RESOLVED)))
                (progn
                (cl-return-from jreturn (jm_tryAnother_1 this l_anyType)))
                (progn
                (JR.throw (JR.newException "Exception" (JR.lexicalField this 'f_HOST_NOT_RESOLVED_MSG)))))))
 ((JR.catchMatches jcaught (quote (XmlRpcException ))) (let ((l_e (JR.caught jcaught)))
            (cl-return-from jreturn (jm_tryAnother_1 this l_anyType))))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (cl-return-from jreturn (jm_tryAnother_1 this l_anyType)))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "XmlRpcRemoteLogClient" "XmlRpcAbeClient")


(JR.classPackage "XmlRpcRemoteLogClient" "org.allbinary.logic.communication.log")

