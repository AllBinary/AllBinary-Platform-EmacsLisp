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
;;;; package views.business.context.modules.storefront.generator

(defclass PreviewGeneratorStoreFrontContextView (GeneratorStoreFrontContextView)
  ((f_logUtil :initform nil)))

    
(defun PreviewGeneratorStoreFrontContextView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'PreviewGeneratorStoreFrontContextView)))
    (PreviewGeneratorStoreFrontContextView.jinit_1 this l_transformInfoInterface)
    this))

(defun PreviewGeneratorStoreFrontContextView.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "GeneratorStoreFrontContextView" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_view_0) (cl-defgeneric jm_view_0 (this)))
(cl-defmethod jm_view_0 ((this PreviewGeneratorStoreFrontContextView))
  (let (l_httpTransformInfoInterface)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_httpTransformInfoInterface (jm_getTransformInfoInterface_0 this))
            (jm_put_2 (jm_getPropertiesHashMap_0 l_httpTransformInfoInterface) (slot-value (TransformInfoData.jm_getInstance_0) 'f_PARTIAL) (JR.concat (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE) (slot-value (TransformInfosData.jm_getInstance_0) 'f_PREVIEW)))
            (cl-return-from jreturn (jm_view_1 this (slot-value (TransformInfosData.jm_getInstance_0) 'f_PREVIEW)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "view()" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "PreviewGeneratorStoreFrontContextView" "GeneratorStoreFrontContextView")


(JR.classPackage "PreviewGeneratorStoreFrontContextView" "views.business.context.modules.storefront.generator")

