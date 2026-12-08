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
;;;; package views.business.context.modules.storefront.customizer.bodies.generic

(defclass GenericBodyCustomizerView (HttpStoreComponentView)
  ((f_logUtil :initform nil)
   (f_body :initform nil)))

(JR.registerInterfaces (quote GenericBodyCustomizerView) (quote (DomNodeInterface )))

(defvar GenericBodyCustomizerView.jcell_NAME :jnone)
(defun GenericBodyCustomizerView.jstatic_NAME ()
  (when (eq GenericBodyCustomizerView.jcell_NAME :jnone) (setq GenericBodyCustomizerView.jcell_NAME nil) (setq GenericBodyCustomizerView.jcell_NAME "None"))
  GenericBodyCustomizerView.jcell_NAME)
(defun GenericBodyCustomizerView.jset_NAME (value) (setq GenericBodyCustomizerView.jcell_NAME value))
(gv-define-simple-setter GenericBodyCustomizerView.jstatic_NAME GenericBodyCustomizerView.jset_NAME)

    
(defun GenericBodyCustomizerView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'GenericBodyCustomizerView)))
    (GenericBodyCustomizerView.jinit_1 this l_transformInfoInterface)
    this))

(defun GenericBodyCustomizerView.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "HttpStoreComponentView" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
     nil)))
  this)

    
(unless (fboundp 'jm_addDomNodeInterfaces_0) (cl-defgeneric jm_addDomNodeInterfaces_0 (this)))
(cl-defmethod jm_addDomNodeInterfaces_0 ((this GenericBodyCustomizerView))
  (let ()
    (cl-block jreturn
        (jm_addDomNodeInterface_1 this (JR.lexicalField this 'f_body))
        (jm_addDomNodeInterface_1 this this))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this GenericBodyCustomizerView) l_document)
  (let (l_pageName)
    (cl-block jreturn
        (setf l_pageName (jm_getPageNameHack_2 (TransformTemplateCustomizerUtil.jm_getInstance_0) (jm_getName_0 (jm_getTransformInfoInterface_0 this)) (jm_getStoreName_0 (jm_getWeblisketSession_0 this))))
        (if (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) l_pageName)
            (progn
            (setf l_pageName (GenericBodyCustomizerView.jstatic_NAME))))
        (cl-return-from jreturn (ModDomHelper.jm_createNameValueNodes_3 l_document (slot-value (PageData.jm_getInstance_0) 'f_NAME) l_pageName)))))

    
(unless (fboundp 'jm_view_0) (cl-defgeneric jm_view_0 (this)))
(cl-defmethod jm_view_0 ((this GenericBodyCustomizerView))
  (let (l_success l_result)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_addDomNodeInterfaces_0 this)
            (setf l_success (XmlDocumentHelper.jm_toString_1 (jm_getDoc_0 this)))
            (setf l_result (jm_translate_1 (StoreTransformer.jnew_2 (JR.lexicalField this 'f_abeClientInformation) (jm_getTransformInfoInterface_0 this)) l_success))
            (cl-return-from jreturn (StringEscapeUtils.jm_unescapeHtml3_1 l_result))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "view()" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "GenericBodyCustomizerView" "HttpStoreComponentView")
(JR.inheritStatics "GenericBodyCustomizerView" "DomNodeInterface")


(JR.classPackage "GenericBodyCustomizerView" "views.business.context.modules.storefront.customizer.bodies.generic")

