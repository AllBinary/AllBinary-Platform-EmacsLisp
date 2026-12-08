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
;;;; package org.allbinary.game.combat.destroy

(defclass DestroyedLayerProcessor (BasicLayerProcessor)
  ())

(defvar DestroyedLayerProcessor.jcell_DESTROYED_LAYER_PROCESSOR :jnone)
(defun DestroyedLayerProcessor.jstatic_DESTROYED_LAYER_PROCESSOR ()
  (when (eq DestroyedLayerProcessor.jcell_DESTROYED_LAYER_PROCESSOR :jnone) (setq DestroyedLayerProcessor.jcell_DESTROYED_LAYER_PROCESSOR nil) (setq DestroyedLayerProcessor.jcell_DESTROYED_LAYER_PROCESSOR (BasicLayerProcessor.jstatic_NULL_LAYER_PROCESSOR)))
  DestroyedLayerProcessor.jcell_DESTROYED_LAYER_PROCESSOR)
(defun DestroyedLayerProcessor.jset_DESTROYED_LAYER_PROCESSOR (value) (setq DestroyedLayerProcessor.jcell_DESTROYED_LAYER_PROCESSOR value))
(gv-define-simple-setter DestroyedLayerProcessor.jstatic_DESTROYED_LAYER_PROCESSOR DestroyedLayerProcessor.jset_DESTROYED_LAYER_PROCESSOR)

    
(defun DestroyedLayerProcessor.jnew_0 ()
  (let ((this (make-instance 'DestroyedLayerProcessor)))
    (DestroyedLayerProcessor.jinit_0 this)
    this))

(defun DestroyedLayerProcessor.jinit_0 (this)
  (JR.superInit "BasicLayerProcessor" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun DestroyedLayerProcessor.jm_init_0 ()
  (let ()
    (cl-block jreturn
        (setf (DestroyedLayerProcessor.jstatic_DESTROYED_LAYER_PROCESSOR) (DestroyedLayerProcessor.jnew_0)))))

    
(defun DestroyedLayerProcessor.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (DestroyedLayerProcessor.jstatic_DESTROYED_LAYER_PROCESSOR)))))

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this DestroyedLayerProcessor) l_allBinaryLayerManager)
  (if (or (and l_allBinaryLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_allBinaryLayerManager 'AllBinaryLayerManager)))) (cl-call-next-method)
  (let (l_list l_size l_destroyedEventHandler l_destroyEventCircularStaticPool l_destroyedEvent l_layerInterface l_layerInterfaceCanBeNull l_commonStrings l_index)
    (cl-block jreturn
        (setf l_list (jm_getList_0 this))
        (setf l_size (jm_size_0 l_list))
        (setf l_destroyedEventHandler (DestroyedEventHandler.jm_getInstance_0))
        (setf l_destroyEventCircularStaticPool (DestroyEventCircularStaticPool.jm_getInstance_0))
        (setf l_destroyedEvent nil)
        (setf l_layerInterface nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_layerInterfaceCanBeNull (aref (slot-value l_list 'f_objectArray) l_index))
            (if (not (null l_layerInterfaceCanBeNull))
                (progn
                (setf l_layerInterface l_layerInterfaceCanBeNull)
                (jm_remove_1 l_allBinaryLayerManager l_layerInterface)
                (setf l_destroyedEvent (jm_getInstanceForLayer_1 l_destroyEventCircularStaticPool l_layerInterface))
                (jm_fireEvent_1 l_destroyedEventHandler l_destroyedEvent))
                (progn
                (setf l_commonStrings (CommonStrings.jm_getInstance_0)))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_clear_0 l_list)))))
(JR.inheritStatics "DestroyedLayerProcessor" "BasicLayerProcessor")


(JR.classPackage "DestroyedLayerProcessor" "org.allbinary.game.combat.destroy")

