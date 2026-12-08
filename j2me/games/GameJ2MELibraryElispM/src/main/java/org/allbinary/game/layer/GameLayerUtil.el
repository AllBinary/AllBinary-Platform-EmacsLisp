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

(defclass GameLayerUtil (JObject)
  ())

    
(defun GameLayerUtil.jnew_0 ()
  (let ((this (make-instance 'GameLayerUtil)))
    (GameLayerUtil.jinit_0 this)
    this))

(defun GameLayerUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun GameLayerUtil.jm_isOnScreen_1 (l_layer)
  (let (l_displayInfo l_viewPosition)
    (cl-block jreturn
        (setf l_displayInfo (DisplayInfoSingleton.jm_getInstance_0))
        (setf l_viewPosition (jm_getViewPosition_0 l_layer))
        (cl-return-from jreturn (GameLayerUtil.jm_isInside_8 (jm_getX_0 l_viewPosition) (jm_getY_0 l_viewPosition) (jm_getX2_0 l_viewPosition) (jm_getY2_0 l_viewPosition) 0 0 (jm_getLastWidth_0 l_displayInfo) (jm_getLastHeight_0 l_displayInfo))))))

    
(defun GameLayerUtil.jm_isInside_8 (l_rectX1 l_rectY1 l_rectX2 l_rectY2 l_rect2X1 l_rect2Y1 l_rect2X2 l_rect2Y2)
  (let ()
    (cl-block jreturn
        (if (and (and (and (> l_rectX1 l_rect2X1) (< l_rectX2 l_rect2X2)) (> l_rectY1 l_rect2Y1)) (< l_rectY2 l_rect2Y2))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))


(JR.classPackage "GameLayerUtil" "org.allbinary.game.layer")

