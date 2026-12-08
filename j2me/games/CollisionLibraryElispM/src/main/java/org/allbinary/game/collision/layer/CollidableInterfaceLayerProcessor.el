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
;;;; package org.allbinary.game.collision.layer

(defclass CollidableInterfaceLayerProcessor (LayerProcessor)
  ())

    
(defun CollidableInterfaceLayerProcessor.jnew_0 ()
  (let ((this (make-instance 'CollidableInterfaceLayerProcessor)))
    (CollidableInterfaceLayerProcessor.jinit_0 this)
    this))

(defun CollidableInterfaceLayerProcessor.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "LayerProcessor" 1 this (CollidableInterfaceLayerManager.jnew_0)) nil)))
  this)

    
(unless (fboundp 'jm_processAt_3) (cl-defgeneric jm_processAt_3 (this p1 p2 p3)))
(cl-defmethod jm_processAt_3 ((this CollidableInterfaceLayerProcessor) l_allBinaryLayerManager l_layerInterface l_index)
  (if (or (and l_allBinaryLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_allBinaryLayerManager 'AllBinaryLayerManager))) (and l_layerInterface (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayer) (not (JR.instanceOf l_layerInterface 'AllBinaryLayer)))) (cl-call-next-method)
  (let (l_collidableInterfaceCompositeInterface)
    (cl-block jreturn
        (setf l_collidableInterfaceCompositeInterface l_layerInterface)
        (if (jm_isCollidable_1 (jm_getCollidableInferface_0 l_collidableInterfaceCompositeInterface) l_collidableInterfaceCompositeInterface)
            (progn
            (jm_process_3 (AllBinaryCollisionManager.jm_getInstance_0) (jm_getLayerManager_0 this) l_collidableInterfaceCompositeInterface l_index)))))))

    
(unless (fboundp 'jm_isProcessorLayer_1) (cl-defgeneric jm_isProcessorLayer_1 (this p1)))
(cl-defmethod jm_isProcessorLayer_1 ((this CollidableInterfaceLayerProcessor) l_layerInterface)
  (if (or (and l_layerInterface (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayer) (not (JR.instanceOf l_layerInterface 'AllBinaryLayer)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (if (jm_implmentsCollidableInterface_0 l_layerInterface)
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil)))))))
(JR.inheritStatics "CollidableInterfaceLayerProcessor" "LayerProcessor")


(JR.classPackage "CollidableInterfaceLayerProcessor" "org.allbinary.game.collision.layer")

