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
;;;; package org.allbinary.logic.visual.transform.info.objectConfig.generator

(defclass TransformInfoObjectConfigGeneratorFactory (JObject)
  ((f_logUtil :initform nil)))

(JR.registerInterfaces (quote TransformInfoObjectConfigGeneratorFactory) (quote (TransformInfoObjectConfigGeneratorFactoryInterface )))

(defvar TransformInfoObjectConfigGeneratorFactory.jcell_instance :jnone)
(defun TransformInfoObjectConfigGeneratorFactory.jstatic_instance ()
  (when (eq TransformInfoObjectConfigGeneratorFactory.jcell_instance :jnone) (setq TransformInfoObjectConfigGeneratorFactory.jcell_instance nil) (setq TransformInfoObjectConfigGeneratorFactory.jcell_instance (TransformInfoObjectConfigGeneratorFactory.jnew_0)))
  TransformInfoObjectConfigGeneratorFactory.jcell_instance)
(defun TransformInfoObjectConfigGeneratorFactory.jset_instance (value) (setq TransformInfoObjectConfigGeneratorFactory.jcell_instance value))
(gv-define-simple-setter TransformInfoObjectConfigGeneratorFactory.jstatic_instance TransformInfoObjectConfigGeneratorFactory.jset_instance)

    
(defun TransformInfoObjectConfigGeneratorFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TransformInfoObjectConfigGeneratorFactory.jstatic_instance)))))

    
(defun TransformInfoObjectConfigGeneratorFactory.jnew_0 ()
  (let ((this (make-instance 'TransformInfoObjectConfigGeneratorFactory)))
    (TransformInfoObjectConfigGeneratorFactory.jinit_0 this)
    this))

(defun TransformInfoObjectConfigGeneratorFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this TransformInfoObjectConfigGeneratorFactory) l_transformInfoInterface)
  (let (l_type l_commonStrings)
    (cl-block jreturn
        (setf l_type (jm_getOutputTypeName_0 (jm_getObjectConfigInterface_0 l_transformInfoInterface)))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Generating Instance for type: " l_type) this (slot-value l_commonStrings 'f_GET_INSTANCE))))
        (if (or (or (null l_type) (= (JR.compareTo l_type (slot-value (InputOutputTypeData.jm_getInstance_0) 'f_RESPONSE)) 0)) (jm_isChild_0 l_transformInfoInterface))
            (progn
            (cl-return-from jreturn (BasicGenerator.jnew_0)))
            (if (= (JR.compareTo l_type (slot-value (InputOutputTypeData.jm_getInstance_0) 'f_FILE)) 0)
            (progn
            (cl-return-from jreturn (StoreFileGenerator.jnew_1 l_transformInfoInterface)))
            (progn
            (JR.throw (JR.newException "Exception" "No Such TransformInfoObjectConfigGenerator Type"))))))))
(JR.inheritStatics "TransformInfoObjectConfigGeneratorFactory" "TransformInfoObjectConfigGeneratorFactoryInterface")


(JR.classPackage "TransformInfoObjectConfigGeneratorFactory" "org.allbinary.logic.visual.transform.info.objectConfig.generator")

