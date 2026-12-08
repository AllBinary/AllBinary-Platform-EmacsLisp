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
;;;; package org.allbinary.logic.visual.transform.template

(defclass TransformTemplateFactory (JObject)
  ((f_logUtil :initform nil)))

(defvar TransformTemplateFactory.jcell_instance :jnone)
(defun TransformTemplateFactory.jstatic_instance ()
  (when (eq TransformTemplateFactory.jcell_instance :jnone) (setq TransformTemplateFactory.jcell_instance nil) (setq TransformTemplateFactory.jcell_instance (TransformTemplateFactory.jnew_0)))
  TransformTemplateFactory.jcell_instance)
(defun TransformTemplateFactory.jset_instance (value) (setq TransformTemplateFactory.jcell_instance value))
(gv-define-simple-setter TransformTemplateFactory.jstatic_instance TransformTemplateFactory.jset_instance)

    
(defun TransformTemplateFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TransformTemplateFactory.jstatic_instance)))))

    
(defun TransformTemplateFactory.jnew_0 ()
  (let ((this (make-instance 'TransformTemplateFactory)))
    (TransformTemplateFactory.jinit_0 this)
    this))

(defun TransformTemplateFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_4) (cl-defgeneric jm_getInstance_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_getInstance_4 ((this TransformTemplateFactory) l_abeClientInformation l_templateName l_propertiesHashMap l_pageContext)
  (let (l_transformInfoEntity l_transformInfoInterface l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_transformInfoEntity (TransformInfoEntityBuilder.jm_getInstance_0))
            (setf l_transformInfoInterface (jm_get_3 l_transformInfoEntity l_templateName l_propertiesHashMap l_pageContext))
            (cl-return-from jreturn (jm_getInstance_2 (TransformInfoObjectFactory.jm_getInstance_0) l_abeClientInformation l_transformInfoInterface))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed To Get Instance")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORYERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat l_error l_templateName) "->TemplateFactory") this "getInstance(viewName, HashMap, PageContext)" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "TransformTemplateFactory" "org.allbinary.logic.visual.transform.template")

