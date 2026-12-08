;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.graphics.form.item

(defclass ABCustomItemInterface (JObject)
  ())

(defun ABCustomItemInterface.jnew_0 ()
  (let ((this (make-instance 'ABCustomItemInterface)))
    (ABCustomItemInterface.jinit_0 this)
    this))

(defun ABCustomItemInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getMinimumWidth_0) (cl-defgeneric jm_getMinimumWidth_0 (this)))
(cl-defmethod jm_getMinimumWidth_0 ((this ABCustomItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getMinimumWidth")))

    
(unless (fboundp 'jm_getMinimumHeight_0) (cl-defgeneric jm_getMinimumHeight_0 (this)))
(cl-defmethod jm_getMinimumHeight_0 ((this ABCustomItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getMinimumHeight")))

    
(unless (fboundp 'jm_getLabel_0) (cl-defgeneric jm_getLabel_0 (this)))
(cl-defmethod jm_getLabel_0 ((this ABCustomItemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getLabel")))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this ABCustomItemInterface) l_graphics l_x l_y)
  (JR.throw (JR.newException "AbstractMethodError" "paintXY")))

    
(unless (fboundp 'jm_paintUnselected_3) (cl-defgeneric jm_paintUnselected_3 (this p1 p2 p3)))
(cl-defmethod jm_paintUnselected_3 ((this ABCustomItemInterface) l_graphics l_x l_y)
  (JR.throw (JR.newException "AbstractMethodError" "paintUnselected")))


(JR.classPackage "ABCustomItemInterface" "org.allbinary.graphics.form.item")

