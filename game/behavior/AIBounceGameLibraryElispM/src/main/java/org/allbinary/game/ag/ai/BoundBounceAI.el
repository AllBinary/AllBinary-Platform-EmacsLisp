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
;;;; package org.allbinary.game.ag.ai

(defclass BoundBounceAI (BasicAI)
  ((f_currentRelativeAngle :initform 0)
   (f_layerBounds :initform nil)
   (f_boundsVisitorInterface :initform nil)))

    
(defun BoundBounceAI.jnew_4 (l_ownerLayerInterface l_gameInput l_layerBounds l_boundsVisitorInterface)
  (let ((this (make-instance 'BoundBounceAI)))
    (BoundBounceAI.jinit_4 this l_ownerLayerInterface l_gameInput l_layerBounds l_boundsVisitorInterface)
    this))

(defun BoundBounceAI.jinit_4 (this l_ownerLayerInterface l_gameInput l_layerBounds l_boundsVisitorInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicAI" 2 this l_ownerLayerInterface l_gameInput)
    (setf (slot-value this 'f_currentRelativeAngle) 0)
    
     nil)
        (setf (JR.lexicalField this 'f_layerBounds) l_layerBounds)
        (setf (JR.lexicalField this 'f_boundsVisitorInterface) l_boundsVisitorInterface)))
  this)

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this BoundBounceAI) l_graphics)
  (let (l_rectange)
    (cl-block jreturn
        (setf l_rectange (jm_getRectangleP_0 (JR.lexicalField this 'f_layerBounds)))
        (jm_drawRect_4 l_graphics (jm_getX_0 (jm_getPoint_0 l_rectange)) (jm_getY_0 (jm_getPoint_0 l_rectange)) (jm_getWidth_0 l_rectange) (jm_getHeight_0 l_rectange)))))

    
(unless (fboundp 'jm_processAI_1) (cl-defgeneric jm_processAI_1 (this p1)))
(cl-defmethod jm_processAI_1 ((this BoundBounceAI) l_allBinaryLayerManager)
  (if (or (and l_allBinaryLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_allBinaryLayerManager 'AllBinaryLayerManager)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_visit_1 (JR.lexicalField this 'f_layerBounds) (JR.lexicalField this 'f_boundsVisitorInterface))))))
(JR.inheritStatics "BoundBounceAI" "BasicAI")


(JR.classPackage "BoundBounceAI" "org.allbinary.game.ag.ai")

