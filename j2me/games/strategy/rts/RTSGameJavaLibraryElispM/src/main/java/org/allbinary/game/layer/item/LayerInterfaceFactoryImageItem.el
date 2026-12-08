;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2003 AllBinary 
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
;;;; package org.allbinary.game.layer.item

(defclass LayerInterfaceFactoryImageItem (ABCustomImageItem)
  ((f_animationArray :initform nil)
   (f_layerInterfaceFactoryInterface :initform nil)))

    
(defun LayerInterfaceFactoryImageItem.jnew_7 (l_label l_img l_layout l_altText l_basicColor l_animationArray l_layerInterfaceFactoryInterface)
  (let ((this (make-instance 'LayerInterfaceFactoryImageItem)))
    (LayerInterfaceFactoryImageItem.jinit_7 this l_label l_img l_layout l_altText l_basicColor l_animationArray l_layerInterfaceFactoryInterface)
    this))

(defun LayerInterfaceFactoryImageItem.jinit_7 (this l_label l_img l_layout l_altText l_basicColor l_animationArray l_layerInterfaceFactoryInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ABCustomImageItem" 6 this l_label l_img l_layout l_altText l_basicColor 0)
    
     nil)
        (setf (JR.lexicalField this 'f_animationArray) l_animationArray)
        (setf (JR.lexicalField this 'f_layerInterfaceFactoryInterface) l_layerInterfaceFactoryInterface)))
  this)

    
(unless (fboundp 'jm_getLayerInterfaceFactoryInterface_0) (cl-defgeneric jm_getLayerInterfaceFactoryInterface_0 (this)))
(cl-defmethod jm_getLayerInterfaceFactoryInterface_0 ((this LayerInterfaceFactoryImageItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_layerInterfaceFactoryInterface)))))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this LayerInterfaceFactoryImageItem) l_graphics l_x l_y)
  (let (l_index)
    (cl-block jreturn
        (JR.superCall (quote ABCustomImageItem) (function jm_paintXY_3) this l_graphics l_x l_y)
        (progn
            (setf l_index (length (JR.lexicalField this 'f_animationArray)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (jm_paintXY_3 (aref (JR.lexicalField this 'f_animationArray) l_index) l_graphics l_x l_y))))))))
(JR.inheritStatics "LayerInterfaceFactoryImageItem" "ABCustomImageItem")


(JR.classPackage "LayerInterfaceFactoryImageItem" "org.allbinary.game.layer.item")

