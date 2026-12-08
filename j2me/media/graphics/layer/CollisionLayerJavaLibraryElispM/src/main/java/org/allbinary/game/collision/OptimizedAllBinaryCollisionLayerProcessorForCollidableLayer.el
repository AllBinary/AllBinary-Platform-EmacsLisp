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
;;;; package org.allbinary.game.collision

(defclass OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer (LayerProcessor)
  ())

    
(defun OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.jnew_0 ()
  (let ((this (make-instance 'OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer)))
    (OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.jinit_0 this)
    this))

(defun OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "LayerProcessor" 1 this (OptimizedAllBinaryCollisionLayerManager.jnew_0)) nil)))
  this)

    
(unless (fboundp 'jm_processAt_3) (cl-defgeneric jm_processAt_3 (this p1 p2 p3)))
(cl-defmethod jm_processAt_3 ((this OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer) l_allBinaryLayerManager l_layerInterface l_startIndex)
  (if (or (and l_allBinaryLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_allBinaryLayerManager 'AllBinaryLayerManager))) (and l_layerInterface (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayer) (not (JR.instanceOf l_layerInterface 'AllBinaryLayer)))) (cl-call-next-method)
  (let (l_collidableInterfaceCompositeInterface l_collidableBase l_layerManager l_size l_collidableInterfaceCompositeInterface2 l_collidableBase2 l_index)
    (cl-block jreturn
        (setf l_collidableInterfaceCompositeInterface l_layerInterface)
        (setf l_collidableBase (jm_getCollidableInferface_0 l_collidableInterfaceCompositeInterface))
        (if (jm_isCollidable_1 l_collidableBase l_collidableInterfaceCompositeInterface)
            (progn
            (setf l_layerManager (jm_getLayerManager_0 this))
            (setf l_size (jm_getSize_0 l_layerManager))
            (setf l_collidableInterfaceCompositeInterface2 nil)
            (setf l_collidableBase2 nil)
            (progn
                (setf l_index (JR.i32 (+ l_startIndex 1)))
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_collidableInterfaceCompositeInterface2 (jm_getLayerAt_1 l_layerManager l_index))
                (setf l_collidableBase2 (jm_getCollidableInferface_0 l_collidableInterfaceCompositeInterface2))
                (if (and (jm_isCollidable_1 l_collidableBase2 l_collidableInterfaceCompositeInterface) (jm_isCollision_2 l_collidableBase l_collidableInterfaceCompositeInterface l_collidableInterfaceCompositeInterface2))
                    (progn
                    (jm_collide_2 l_collidableBase l_collidableInterfaceCompositeInterface l_collidableInterfaceCompositeInterface2)
                    (jm_collide_2 l_collidableBase2 l_collidableInterfaceCompositeInterface2 l_collidableInterfaceCompositeInterface))))
                    (setf l_index (JR.i32 (+ l_index 1))))))))))))

    
(unless (fboundp 'jm_isProcessorLayer_1) (cl-defgeneric jm_isProcessorLayer_1 (this p1)))
(cl-defmethod jm_isProcessorLayer_1 ((this OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer) l_layerInterface)
  (if (or (and l_layerInterface (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayer) (not (JR.instanceOf l_layerInterface 'AllBinaryLayer)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (if (jm_implmentsCollidableInterface_0 l_layerInterface)
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil)))))))
(JR.inheritStatics "OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer" "LayerProcessor")


(JR.classPackage "OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer" "org.allbinary.game.collision")

