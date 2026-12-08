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
;;;; package org.allbinary.layer

(defclass BasicLayerProcessor (JObject)
  ((f_logUtil :initform nil)
   (f_list :initform nil)))

(defvar BasicLayerProcessor.jcell_NULL_LAYER_PROCESSOR :jnone)
(defun BasicLayerProcessor.jstatic_NULL_LAYER_PROCESSOR ()
  (when (eq BasicLayerProcessor.jcell_NULL_LAYER_PROCESSOR :jnone) (setq BasicLayerProcessor.jcell_NULL_LAYER_PROCESSOR nil) (setq BasicLayerProcessor.jcell_NULL_LAYER_PROCESSOR (BasicLayerProcessor.jnew_0)))
  BasicLayerProcessor.jcell_NULL_LAYER_PROCESSOR)
(defun BasicLayerProcessor.jset_NULL_LAYER_PROCESSOR (value) (setq BasicLayerProcessor.jcell_NULL_LAYER_PROCESSOR value))
(gv-define-simple-setter BasicLayerProcessor.jstatic_NULL_LAYER_PROCESSOR BasicLayerProcessor.jset_NULL_LAYER_PROCESSOR)

    
(defun BasicLayerProcessor.jnew_0 ()
  (let ((this (make-instance 'BasicLayerProcessor)))
    (BasicLayerProcessor.jinit_0 this)
    this))

(defun BasicLayerProcessor.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this BasicLayerProcessor) l_layerInterface)
  (let ()
    (cl-block jreturn
        (if (not (jm_contains_1 (JR.lexicalField this 'f_list) l_layerInterface))
            (progn
            (jm_add_1 (JR.lexicalField this 'f_list) l_layerInterface))))))

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this BasicLayerProcessor) l_allBinaryLayerManager)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (slot-value (CommonStrings.jm_getInstance_0) 'f_NOT_IMPLEMENTED))))))

    
(unless (fboundp 'jm_getList_0) (cl-defgeneric jm_getList_0 (this)))
(cl-defmethod jm_getList_0 ((this BasicLayerProcessor))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_list)))))


(JR.classPackage "BasicLayerProcessor" "org.allbinary.layer")

