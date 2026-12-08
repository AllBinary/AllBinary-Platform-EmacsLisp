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
;;;; package org.allbinary.game.layer

(defclass PlayerGameInputGameLayer (AllBinaryGameLayer)
  ((f_playerGameInput :initform nil)))

(JR.registerInterfaces (quote PlayerGameInputGameLayer) (quote (PlayerGameInputCompositeInterface )))

    
(defun PlayerGameInputGameLayer.jnew_1 (l_playerInputId)
  (let ((this (make-instance 'PlayerGameInputGameLayer)))
    (PlayerGameInputGameLayer.jinit_1 this l_playerInputId)
    this))

(defun PlayerGameInputGameLayer.jinit_1 (this l_playerInputId)
  (let (l_canvasStrings)
    (cl-block jreturn
        (progn (JR.superInit "AllBinaryGameLayer" 3 this (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (Rectangle.jnew_3 (slot-value (PointFactory.jm_getInstance_0) 'f_ZERO_ZERO) 0 0) (StaticViewPosition.jnew_3 0 0 0))
     nil)
        (setf (JR.lexicalField this 'f_playerGameInput) (PlayerGameInput.jnew_3 (jm_getGameKeyEventList_0 this) (BasicArrayListD.jnew_0) l_playerInputId))
        (setf l_canvasStrings (CanvasStrings.jm_getInstance_0))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Danger Danger Danger: Should Not Be Called Except For Testing Input" this (slot-value l_canvasStrings 'f_PAINT))))
  this)

    
(unless (fboundp 'jm_getPlayerGameInput_0) (cl-defgeneric jm_getPlayerGameInput_0 (this)))
(cl-defmethod jm_getPlayerGameInput_0 ((this PlayerGameInputGameLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_playerGameInput)))))

    
(unless (fboundp 'jm_initInputProcessors_0) (cl-defgeneric jm_initInputProcessors_0 (this)))
(cl-defmethod jm_initInputProcessors_0 ((this PlayerGameInputGameLayer))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_processInput_1) (cl-defgeneric jm_processInput_1 (this p1)))
(cl-defmethod jm_processInput_1 ((this PlayerGameInputGameLayer) l_myManager)
  (if (or (and l_myManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_myManager 'AllBinaryLayerManager)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn nil))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this PlayerGameInputGameLayer) l_graphics)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "PlayerGameInputGameLayer" "AllBinaryGameLayer")
(JR.inheritStatics "PlayerGameInputGameLayer" "PlayerGameInputCompositeInterface")


(JR.classPackage "PlayerGameInputGameLayer" "org.allbinary.game.layer")

