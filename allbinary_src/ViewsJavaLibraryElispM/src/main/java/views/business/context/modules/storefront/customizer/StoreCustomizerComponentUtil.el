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
;;;; package views.business.context.modules.storefront.customizer

(defclass StoreCustomizerComponentUtil (JObject)
  ((f_logUtil :initform nil)))

(defvar StoreCustomizerComponentUtil.jcell_instance :jnone)
(defun StoreCustomizerComponentUtil.jstatic_instance ()
  (when (eq StoreCustomizerComponentUtil.jcell_instance :jnone) (setq StoreCustomizerComponentUtil.jcell_instance nil) (setq StoreCustomizerComponentUtil.jcell_instance (StoreCustomizerComponentUtil.jnew_0)))
  StoreCustomizerComponentUtil.jcell_instance)
(defun StoreCustomizerComponentUtil.jset_instance (value) (setq StoreCustomizerComponentUtil.jcell_instance value))
(gv-define-simple-setter StoreCustomizerComponentUtil.jstatic_instance StoreCustomizerComponentUtil.jset_instance)

    
(defun StoreCustomizerComponentUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (StoreCustomizerComponentUtil.jstatic_instance)))))

    
(defun StoreCustomizerComponentUtil.jnew_0 ()
  (let ((this (make-instance 'StoreCustomizerComponentUtil)))
    (StoreCustomizerComponentUtil.jinit_0 this)
    this))

(defun StoreCustomizerComponentUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_generate_2) (cl-defgeneric jm_generate_2 (this p1 p2)))
(cl-defmethod jm_generate_2 ((this StoreCustomizerComponentUtil) l_abeClientInformation l_transformInfoInterface)
  (let (l_customizerUtil l_allCustomizedViews l_size l_nextTransformInfoInterface l_allViewsToBeModified l_index)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Generating Modified Views For: " (jm_getName_0 l_transformInfoInterface)) this "generateModifiedViews()")))
        (setf l_customizerUtil (CustomizerUtil.jm_getInstance_0))
        (setf l_allCustomizedViews (jm_getTransformInfoObjectConfigGroupComponentNodes_1 l_customizerUtil l_transformInfoInterface))
        (setf l_size (jm_size_0 l_allCustomizedViews))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_nextTransformInfoInterface (jm_get_1 l_allCustomizedViews l_index))
            (setf l_allViewsToBeModified (jm_getTransformInfoObjectConfigComponentNodesToCustomize_2 l_customizerUtil l_transformInfoInterface l_nextTransformInfoInterface))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "View or component that was modified by a Customizer: " (jm_getName_0 l_nextTransformInfoInterface)) this "generateModifiedViews()")))
            (jm_generate_3 this l_abeClientInformation l_transformInfoInterface l_allViewsToBeModified))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))

    
(unless (fboundp 'jm_generate_3) (cl-defgeneric jm_generate_3 (this p1 p2 p3)))
(cl-defmethod jm_generate_3 ((this StoreCustomizerComponentUtil) l_abeClientInformation l_transformInfoInterface l_allViewsToBeModifiedVector)
  (let (l_customizerUtil l_size l_nextTransformInfoInterface l_specifiedTransformInfoInterface l_index)
    (cl-block jreturn
        (setf l_customizerUtil (CustomizerUtil.jm_getInstance_0))
        (setf l_size (jm_size_0 l_allViewsToBeModifiedVector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_nextTransformInfoInterface (jm_get_1 l_allViewsToBeModifiedVector l_index))
            (setf l_specifiedTransformInfoInterface (jm_getTransformInfoInterfaceToCustomize_2 l_customizerUtil l_transformInfoInterface l_nextTransformInfoInterface))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Retrieved: " (jm_getName_0 l_specifiedTransformInfoInterface)) this "generateModifiedViews()")))
            (jm_generate_3 (TransformGeneratorUtil.jm_getInstance_0) l_abeClientInformation l_nextTransformInfoInterface l_specifiedTransformInfoInterface))
                (setf l_index (JR.i32 (+ l_index 1)))))))))


(JR.classPackage "StoreCustomizerComponentUtil" "views.business.context.modules.storefront.customizer")

