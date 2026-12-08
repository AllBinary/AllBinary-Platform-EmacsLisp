;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.view

(defclass ViewPosition (ViewPositionBase)
  ((f_allbinaryLayer :initform nil)))

    
(defun ViewPosition.jm_getInstanceD_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ViewPosition.jnew_3 0 0 0)))))

    
(defun ViewPosition.jnew_3 (l_x l_y l_z)
  (let ((this (make-instance 'ViewPosition)))
    (ViewPosition.jinit_3 this l_x l_y l_z)
    this))

(defun ViewPosition.jinit_3 (this l_x l_y l_z)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ViewPositionBase" 3 this l_x l_y l_z)
    (setf (slot-value this 'f_allbinaryLayer) (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER)) nil)))
  this)

    
(unless (fboundp 'jm_getX_0) (cl-defgeneric jm_getX_0 (this)))
(cl-defmethod jm_getX_0 ((this ViewPosition))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getXP_0 (JR.lexicalField this 'f_allbinaryLayer))))))

    
(unless (fboundp 'jm_getY_0) (cl-defgeneric jm_getY_0 (this)))
(cl-defmethod jm_getY_0 ((this ViewPosition))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getYP_0 (JR.lexicalField this 'f_allbinaryLayer))))))

    
(unless (fboundp 'jm_getZ_0) (cl-defgeneric jm_getZ_0 (this)))
(cl-defmethod jm_getZ_0 ((this ViewPosition))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getZP_0 (JR.lexicalField this 'f_allbinaryLayer))))))

    
(unless (fboundp 'jm_getX2_0) (cl-defgeneric jm_getX2_0 (this)))
(cl-defmethod jm_getX2_0 ((this ViewPosition))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (+ (jm_getX_0 this) (jm_getWidth_0 (JR.lexicalField this 'f_allbinaryLayer))))))))

    
(unless (fboundp 'jm_getY2_0) (cl-defgeneric jm_getY2_0 (this)))
(cl-defmethod jm_getY2_0 ((this ViewPosition))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (+ (jm_getY_0 this) (jm_getHeight_0 (JR.lexicalField this 'f_allbinaryLayer))))))))

    
(unless (fboundp 'jm_getZ2_0) (cl-defgeneric jm_getZ2_0 (this)))
(cl-defmethod jm_getZ2_0 ((this ViewPosition))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (JR.i64 (+ (JR.i64 (jm_getZ_0 this)) (jm_getDepth_0 (JR.lexicalField this 'f_allbinaryLayer)))))))))

    
(unless (fboundp 'jm_setAllbinaryLayer_1) (cl-defgeneric jm_setAllbinaryLayer_1 (this p1)))
(cl-defmethod jm_setAllbinaryLayer_1 ((this ViewPosition) l_allbinaryLayer)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_allbinaryLayer) l_allbinaryLayer))))
(JR.inheritStatics "ViewPosition" "ViewPositionBase")


(JR.classPackage "ViewPosition" "org.allbinary.view")

