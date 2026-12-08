;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2006 AllBinary 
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

(defclass TileLayerItem (ABCustomItem)
  ((f_tiledLayer :initform nil)))

(JR.registerInterfaces (quote TileLayerItem) (quote (ABCustomItemInterface )))

    
(defun TileLayerItem.jnew_6 (l_label l_tiledLayer l_layout l_altText l_backgroundBasicColor l_foregroundBasicColor)
  (let ((this (make-instance 'TileLayerItem)))
    (TileLayerItem.jinit_6 this l_label l_tiledLayer l_layout l_altText l_backgroundBasicColor l_foregroundBasicColor)
    this))

(defun TileLayerItem.jinit_6 (this l_label l_tiledLayer l_layout l_altText l_backgroundBasicColor l_foregroundBasicColor)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ABCustomItem" 3 this l_label l_backgroundBasicColor l_foregroundBasicColor)
     nil)
        (setf (JR.lexicalField this 'f_tiledLayer) l_tiledLayer)))
  this)

    
(unless (fboundp 'jm_setOwner_1) (cl-defgeneric jm_setOwner_1 (this p1)))
(cl-defmethod jm_setOwner_1 ((this TileLayerItem) l_owner)
  (if (or (and l_owner (with-no-warnings (cl-next-method-p)) (cl-find-class 'Screen) (not (JR.instanceOf l_owner 'Screen)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn nil))))

    
(unless (fboundp 'jm_getMinimumWidth_0) (cl-defgeneric jm_getMinimumWidth_0 (this)))
(cl-defmethod jm_getMinimumWidth_0 ((this TileLayerItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getWidth_0 (JR.lexicalField this 'f_tiledLayer))))))

    
(unless (fboundp 'jm_getMinimumHeight_0) (cl-defgeneric jm_getMinimumHeight_0 (this)))
(cl-defmethod jm_getMinimumHeight_0 ((this TileLayerItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getHeight_0 (JR.lexicalField this 'f_tiledLayer))))))

    
(unless (fboundp 'jm_getMinContentHeight_0) (cl-defgeneric jm_getMinContentHeight_0 (this)))
(cl-defmethod jm_getMinContentHeight_0 ((this TileLayerItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getHeight_0 (JR.lexicalField this 'f_tiledLayer))))))

    
(unless (fboundp 'jm_getMinContentWidth_0) (cl-defgeneric jm_getMinContentWidth_0 (this)))
(cl-defmethod jm_getMinContentWidth_0 ((this TileLayerItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getWidth_0 (JR.lexicalField this 'f_tiledLayer))))))

    
(unless (fboundp 'jm_getPrefContentHeight_1) (cl-defgeneric jm_getPrefContentHeight_1 (this p1)))
(cl-defmethod jm_getPrefContentHeight_1 ((this TileLayerItem) l_width)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getHeight_0 (JR.lexicalField this 'f_tiledLayer))))))

    
(unless (fboundp 'jm_getPrefContentWidth_1) (cl-defgeneric jm_getPrefContentWidth_1 (this p1)))
(cl-defmethod jm_getPrefContentWidth_1 ((this TileLayerItem) l_height)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getWidth_0 (JR.lexicalField this 'f_tiledLayer))))))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this TileLayerItem) l_graphics l_x l_y)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_setPosition_3 (JR.lexicalField this 'f_tiledLayer) l_x l_y (jm_getZP_0 (JR.lexicalField this 'f_tiledLayer)))
        (jm_paint_1 (JR.lexicalField this 'f_tiledLayer) l_graphics)))))

    
(unless (fboundp 'jm_paintUnselected_3) (cl-defgeneric jm_paintUnselected_3 (this p1 p2 p3)))
(cl-defmethod jm_paintUnselected_3 ((this TileLayerItem) l_graphics l_x l_y)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn nil))))

    
(unless (fboundp 'jm_getLabel_0) (cl-defgeneric jm_getLabel_0 (this)))
(cl-defmethod jm_getLabel_0 ((this TileLayerItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote ABCustomItem) (function jm_getLabel_0) this)))))
(JR.inheritStatics "TileLayerItem" "ABCustomItem")
(JR.inheritStatics "TileLayerItem" "ABCustomItemInterface")


(JR.classPackage "TileLayerItem" "org.allbinary.game.layer")

