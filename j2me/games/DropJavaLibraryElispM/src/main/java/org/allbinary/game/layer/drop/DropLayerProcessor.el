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
;;;; package org.allbinary.game.layer.drop

(defclass DropLayerProcessor (BasicLayerProcessor)
  ())

(defvar DropLayerProcessor.jcell_LAYER_PROCESSOR :jnone)
(defun DropLayerProcessor.jstatic_LAYER_PROCESSOR ()
  (when (eq DropLayerProcessor.jcell_LAYER_PROCESSOR :jnone) (setq DropLayerProcessor.jcell_LAYER_PROCESSOR nil) (setq DropLayerProcessor.jcell_LAYER_PROCESSOR (DropLayerProcessor.jnew_0)))
  DropLayerProcessor.jcell_LAYER_PROCESSOR)
(defun DropLayerProcessor.jset_LAYER_PROCESSOR (value) (setq DropLayerProcessor.jcell_LAYER_PROCESSOR value))
(gv-define-simple-setter DropLayerProcessor.jstatic_LAYER_PROCESSOR DropLayerProcessor.jset_LAYER_PROCESSOR)

    
(defun DropLayerProcessor.jnew_0 ()
  (let ((this (make-instance 'DropLayerProcessor)))
    (DropLayerProcessor.jinit_0 this)
    this))

(defun DropLayerProcessor.jinit_0 (this)
  (JR.superInit "BasicLayerProcessor" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun DropLayerProcessor.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (DropLayerProcessor.jstatic_LAYER_PROCESSOR)))))

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this DropLayerProcessor) l_allBinaryLayerManager)
  (if (or (and l_allBinaryLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_allBinaryLayerManager 'AllBinaryLayerManager)))) (cl-call-next-method)
  (let (l_list l_size l_layerInterface l_dropLayerInterface l_index)
    (cl-block jreturn
        (setf l_list (jm_getList_0 this))
        (setf l_size (jm_size_0 l_list))
        (setf l_layerInterface nil)
        (setf l_dropLayerInterface nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_layerInterface (aref (slot-value l_list 'f_objectArray) l_index))
            (setf l_dropLayerInterface l_layerInterface)
            (setf l_layerInterface (jm_getDroppedLayer_0 l_dropLayerInterface))
            (jm_append_1 l_allBinaryLayerManager l_layerInterface))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_clear_0 l_list)))))
(JR.inheritStatics "DropLayerProcessor" "BasicLayerProcessor")


(JR.classPackage "DropLayerProcessor" "org.allbinary.game.layer.drop")

