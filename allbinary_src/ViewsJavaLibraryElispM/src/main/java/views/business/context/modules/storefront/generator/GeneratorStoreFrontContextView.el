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

(defclass GeneratorStoreFrontContextView (HttpStoreComponentView)
  ((f_logUtil :initform nil)))

    
(defun GeneratorStoreFrontContextView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'GeneratorStoreFrontContextView)))
    (GeneratorStoreFrontContextView.jinit_1 this l_transformInfoInterface)
    this))

(defun GeneratorStoreFrontContextView.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "HttpStoreComponentView" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "View Name: " (jm_getName_0 l_transformInfoInterface)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))))
  this)

    
(unless (fboundp 'jm_view_1) (cl-defgeneric jm_view_1 (this p1)))
(cl-defmethod jm_view_1 ((this GeneratorStoreFrontContextView) l_group)
  (let (l_result)
    (cl-block jreturn
        (setf l_result (jm_generateComponentsFromObjectConfig_3 (TransformsGeneratorUtil.jm_getInstance_0) (JR.lexicalField this 'f_abeClientInformation) (jm_getTransformInfoInterface_0 this) l_group))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPEXTRAOUTPUT))
            (progn
            (cl-return-from jreturn l_result))
            (progn
            (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))))

    
(unless (fboundp 'jm_view_0) (cl-defgeneric jm_view_0 (this)))
(cl-defmethod jm_view_0 ((this GeneratorStoreFrontContextView))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (jm_view_1 this (slot-value (TransformInfosData.jm_getInstance_0) 'f_ALL)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "view()" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "GeneratorStoreFrontContextView" "HttpStoreComponentView")


(JR.classPackage "GeneratorStoreFrontContextView" "views.business.context.modules.storefront.generator")

