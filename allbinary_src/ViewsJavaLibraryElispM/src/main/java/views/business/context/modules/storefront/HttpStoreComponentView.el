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
;;;; package views.business.context.modules.storefront

(defclass HttpStoreComponentView (HttpComponentView)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)))

    
(defun HttpStoreComponentView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'HttpStoreComponentView)))
    (HttpStoreComponentView.jinit_1 this l_transformInfoInterface)
    this))

(defun HttpStoreComponentView.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "HttpComponentView" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0)) nil)
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "View Name: " (jm_getName_0 l_transformInfoInterface)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
        (jm_setTransformDocumentInterface_1 this (TransformStoreDocumentFactory.jm_getInstance_2 (jm_getPageContext_0 this) (jm_getWeblisketSession_0 this)))))
  this)

    
(unless (fboundp 'jm_view_0) (cl-defgeneric jm_view_0 (this)))
(cl-defmethod jm_view_0 ((this HttpStoreComponentView))
  (let (l_success l_result)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "view")))
            (jm_toXmlDoc_0 this)
            (setf l_success (XmlDocumentHelper.jm_toString_1 (jm_getDoc_0 this)))
            (setf l_result (jm_translate_1 (StoreTransformer.jnew_2 (JR.lexicalField this 'f_abeClientInformation) (jm_getTransformInfoInterface_0 this)) l_success))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "view" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "HttpStoreComponentView" "HttpComponentView")


(JR.classPackage "HttpStoreComponentView" "views.business.context.modules.storefront")

