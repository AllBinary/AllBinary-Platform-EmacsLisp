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
;;;; package org.allbinary.logic.visual.transform.data

(defclass TransformStoreDocument (TransformHttpRequestDocument)
  ((f_logUtil :initform nil)))

    
(defun TransformStoreDocument.jnew_2 (l_pageContext l_weblisketSession)
  (let ((this (make-instance 'TransformStoreDocument)))
    (TransformStoreDocument.jinit_2 this l_pageContext l_weblisketSession)
    this))

(defun TransformStoreDocument.jinit_2 (this l_pageContext l_weblisketSession)
  (let (l_storeName)
    (cl-block jreturn
        (progn (JR.superInit "TransformHttpRequestDocument" 2 this l_pageContext l_weblisketSession)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)
        (condition-case jcaught (progn
            (setf l_storeName (jm_getStoreName_0 l_weblisketSession))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Using Session StoreName: " l_storeName) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
            (jm_appendChild_1 (jm_getBaseNode_0 this) (jm_toXmlNode_1 (StoreFrontViewFactory.jm_getInstance_1 l_storeName) (jm_getDoc_0 this)))
            (jm_appendChild_1 (jm_getBaseNode_0 this) (jm_toXmlNode_1 (RequestParams.jnew_1 (jm_getRequest_0 l_pageContext)) (jm_getDoc_0 this)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught))))))))
  this)

    
(defun TransformStoreDocument.jnew_1 (l_searchRequest)
  (let ((this (make-instance 'TransformStoreDocument)))
    (TransformStoreDocument.jinit_1 this l_searchRequest)
    this))

(defun TransformStoreDocument.jinit_1 (this l_searchRequest)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TransformHttpRequestDocument" 1 this l_searchRequest)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)
        (condition-case jcaught (progn
            (jm_appendChild_1 (jm_getBaseNode_0 this) (jm_toXmlNode_1 (StoreFrontViewFactory.jm_getInstance_1 (jm_getName_0 (jm_getStoreFront_0 l_searchRequest))) (jm_getDoc_0 this)))
            (jm_appendChild_1 (jm_getBaseNode_0 this) (jm_getParamsNode_1 (jm_getParams_0 l_searchRequest) (jm_getDoc_0 this)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught))))))))
  this)
(JR.inheritStatics "TransformStoreDocument" "TransformHttpRequestDocument")


(JR.classPackage "TransformStoreDocument" "org.allbinary.logic.visual.transform.data")

