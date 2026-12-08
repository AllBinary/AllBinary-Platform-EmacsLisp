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
;;;; package org.allbinary.logic.visual.transform.generator

(defclass TransformGeneratorUtil (JObject)
  ((f_logUtil :initform nil)))

(defvar TransformGeneratorUtil.jcell_instance :jnone)
(defun TransformGeneratorUtil.jstatic_instance ()
  (when (eq TransformGeneratorUtil.jcell_instance :jnone) (setq TransformGeneratorUtil.jcell_instance nil) (setq TransformGeneratorUtil.jcell_instance (TransformGeneratorUtil.jnew_0)))
  TransformGeneratorUtil.jcell_instance)
(defun TransformGeneratorUtil.jset_instance (value) (setq TransformGeneratorUtil.jcell_instance value))
(gv-define-simple-setter TransformGeneratorUtil.jstatic_instance TransformGeneratorUtil.jset_instance)

    
(defun TransformGeneratorUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TransformGeneratorUtil.jstatic_instance)))))

    
(defun TransformGeneratorUtil.jnew_0 ()
  (let ((this (make-instance 'TransformGeneratorUtil)))
    (TransformGeneratorUtil.jinit_0 this)
    this))

(defun TransformGeneratorUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(JR.defmethod jm_generate_3 ((this TransformGeneratorUtil) l_abeClientInformation l_transformInfoInterface l_ownerTransformInfoInterface)
  (JR.overload (list
    (list (lambda ( l_abeClientInformation l_transformInfoInterface l_ownerTransformInfoInterface) 
  (let (l_componentInterface l_result l_httpTransformInfoInterface l_inputOutputTypeData)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Generating View: " (jm_getName_0 l_transformInfoInterface)) this "generate()")))
            (setf l_componentInterface (jm_getInstance_3 (TransformFactory.jm_getInstance_0) l_abeClientInformation (jm_getName_0 l_transformInfoInterface) l_ownerTransformInfoInterface))
            (setf l_result (jm_view_0 l_componentInterface))
            (setf l_httpTransformInfoInterface (jm_getTransformInfoInterface_0 l_componentInterface))
            (setf l_inputOutputTypeData (InputOutputTypeData.jm_getInstance_0))
            (if (>= (JR.indexOf l_result "<HTML>") 0)
                (progn
                (jm_put_2 (jm_getPropertiesHashMap_0 l_httpTransformInfoInterface) (slot-value l_inputOutputTypeData 'f_NAME) (slot-value l_inputOutputTypeData 'f_DEFAULT)))
                (progn
                (jm_put_2 (jm_getPropertiesHashMap_0 l_httpTransformInfoInterface) (slot-value l_inputOutputTypeData 'f_NAME) (slot-value l_inputOutputTypeData 'f_DEFAULT_FRAGMENT))))
            (jm_process_1 (StoreFileGenerator.jnew_1 (jm_getTransformInfoInterface_0 l_componentInterface)) l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to generate a view" this "generate()" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught))))))))) (list "L:AbeClientInformationInterface" "L:TransformInfoInterface" "L:TransformInfoInterface"))
    (list (lambda ( l_abeClientInformation l_transformInfoDomNode l_ownerTransformInfoInterface) 
  (let ()
    (cl-block jreturn
        (jm_generate_3 this l_abeClientInformation (jm_getTransformInfoInterface_0 l_transformInfoDomNode) l_ownerTransformInfoInterface)))) (list "L:AbeClientInformationInterface" "L:TransformInfoDomNode" "L:TransformInfoInterface"))) l_abeClientInformation l_transformInfoInterface l_ownerTransformInfoInterface))

    

(JR.classPackage "TransformGeneratorUtil" "org.allbinary.logic.visual.transform.generator")

