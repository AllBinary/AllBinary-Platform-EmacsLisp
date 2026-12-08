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

(defclass TransformsGeneratorUtil (JObject)
  ((f_logUtil :initform nil)))

(defvar TransformsGeneratorUtil.jcell_instance :jnone)
(defun TransformsGeneratorUtil.jstatic_instance ()
  (when (eq TransformsGeneratorUtil.jcell_instance :jnone) (setq TransformsGeneratorUtil.jcell_instance nil) (setq TransformsGeneratorUtil.jcell_instance (TransformsGeneratorUtil.jnew_0)))
  TransformsGeneratorUtil.jcell_instance)
(defun TransformsGeneratorUtil.jset_instance (value) (setq TransformsGeneratorUtil.jcell_instance value))
(gv-define-simple-setter TransformsGeneratorUtil.jstatic_instance TransformsGeneratorUtil.jset_instance)

    
(defun TransformsGeneratorUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TransformsGeneratorUtil.jstatic_instance)))))

    
(defun TransformsGeneratorUtil.jnew_0 ()
  (let ((this (make-instance 'TransformsGeneratorUtil)))
    (TransformsGeneratorUtil.jinit_0 this)
    this))

(defun TransformsGeneratorUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_generateComponentsFromObjectConfig_3) (cl-defgeneric jm_generateComponentsFromObjectConfig_3 (this p1 p2 p3)))
(cl-defmethod jm_generateComponentsFromObjectConfig_3 ((this TransformsGeneratorUtil) l_abeClientInformation l_transformInfoInterface l_group)
  (let (l_transformInfoObjectConfigInterface l_result)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Started Group: " l_group) this "generateComponentsFromObjectConfig(2)")))
        (setf l_transformInfoObjectConfigInterface (jm_getObjectConfigInterface_0 l_transformInfoInterface))
        (setf l_result (jm_generateComponentsFromObjectConfig_4 this l_abeClientInformation l_transformInfoObjectConfigInterface l_transformInfoInterface l_group))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "End Group: " l_group) this "generateComponentsFromObjectConfig(2)")))
        (cl-return-from jreturn l_result))))

    
(unless (fboundp 'jm_generateComponentsFromObjectConfig_4) (cl-defgeneric jm_generateComponentsFromObjectConfig_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_generateComponentsFromObjectConfig_4 ((this TransformsGeneratorUtil) l_abeClientInformation l_transformInfoObjectConfigInterface l_transformInfoInterface l_group)
  (let (l_transformInfoObjectConfigComponentVector l_stringBuffer l_size l_transformInfoObjectConfigComponent l_index)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Started Group: " l_group) this "generateComponentsFromObjectConfig()")))
        (setf l_transformInfoObjectConfigComponentVector (jm_getTransformsGroup_1 l_transformInfoObjectConfigInterface l_group))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer "Processing ")
            (jm_appendint_1 l_stringBuffer (jm_size_0 l_transformInfoObjectConfigComponentVector))
            (jm_append_1 l_stringBuffer " Components Group: ")
            (jm_append_1 l_stringBuffer l_group)
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "generateComponentsFromObjectConfig()")))
        (if (< (jm_size_0 l_transformInfoObjectConfigComponentVector) 1)
            (progn
            (JR.throw (JR.newException "Exception" "No Pages Generated For Template."))))
        (setf l_size (jm_size_0 l_transformInfoObjectConfigComponentVector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_transformInfoObjectConfigComponent (jm_get_1 l_transformInfoObjectConfigComponentVector l_index))
            (jm_generate_3 (TransformGeneratorUtil.jm_getInstance_0) l_abeClientInformation l_transformInfoObjectConfigComponent l_transformInfoInterface))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Done Group: " l_group) this "generateComponentsFromObjectConfig()")))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "<!-- Generated all template views successfully for View: ")
        (jm_append_1 l_stringBuffer (jm_getName_0 l_transformInfoInterface))
        (jm_append_1 l_stringBuffer "-->")
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))


(JR.classPackage "TransformsGeneratorUtil" "org.allbinary.logic.visual.transform.generator")

