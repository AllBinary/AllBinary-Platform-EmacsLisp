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
;;;; package org.allbinary.game.input

(defclass OptimizedGameInputLayerProcessorForCollidableLayer (LayerProcessor)
  ())

    
(defun OptimizedGameInputLayerProcessorForCollidableLayer.jnew_0 ()
  (let ((this (make-instance 'OptimizedGameInputLayerProcessorForCollidableLayer)))
    (OptimizedGameInputLayerProcessorForCollidableLayer.jinit_0 this)
    this))

(defun OptimizedGameInputLayerProcessorForCollidableLayer.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "LayerProcessor" 1 this (OptimizedGameInputLayerManager.jnew_0)) nil)))
  this)

    
(unless (fboundp 'jm_processAt_3) (cl-defgeneric jm_processAt_3 (this p1 p2 p3)))
(cl-defmethod jm_processAt_3 ((this OptimizedGameInputLayerProcessorForCollidableLayer) l_allBinaryLayerManager l_layerInterface l_index)
  (if (or (and l_allBinaryLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_allBinaryLayerManager 'AllBinaryLayerManager))) (and l_layerInterface (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayer) (not (JR.instanceOf l_layerInterface 'AllBinaryLayer)))) (cl-call-next-method)
  (let (l_gameInputInterface)
    (cl-block jreturn
        (setf l_gameInputInterface l_layerInterface)
        (jm_processInput_1 l_gameInputInterface l_allBinaryLayerManager)))))

    
(unless (fboundp 'jm_isProcessorLayer_1) (cl-defgeneric jm_isProcessorLayer_1 (this p1)))
(cl-defmethod jm_isProcessorLayer_1 ((this OptimizedGameInputLayerProcessorForCollidableLayer) l_layerInterface)
  (if (or (and l_layerInterface (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayer) (not (JR.instanceOf l_layerInterface 'AllBinaryLayer)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (if (jm_implmentsGameInputInterface_0 l_layerInterface)
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil)))))))
(JR.inheritStatics "OptimizedGameInputLayerProcessorForCollidableLayer" "LayerProcessor")


(JR.classPackage "OptimizedGameInputLayerProcessorForCollidableLayer" "org.allbinary.game.input")

