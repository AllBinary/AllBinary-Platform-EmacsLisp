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
;;;; package org.allbinary.graphics.j2me

(defclass GraphicsException (Exception)
  ((f_logUtil :initform nil)
   (f_guiLog :initform nil)))

    
(defun GraphicsException.jnew_3 (l_msg l_obj l_method)
  (let ((this (make-instance 'GraphicsException)))
    (GraphicsException.jinit_3 this l_msg l_obj l_method)
    this))

(defun GraphicsException.jinit_3 (this l_msg l_obj l_method)
  (JR.overload (list
    (list (function GraphicsException.jinit_3__1) (list "?" "S" "L:Any" "S"))
    (list (function GraphicsException.jinit_3__2) (list "?" "S" "S" "S"))) this l_msg l_obj l_method))

(defun GraphicsException.jinit_3__1 (this l_msg l_obj l_method)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "Exception" 1 this l_msg)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_guiLog) (GuiLog.jm_getInstance_0)) nil)
        (condition-case jcaught (progn
            (jm_showDialog_1 (JR.lexicalField this 'f_guiLog) l_msg)
            (jm_put_4 (JR.lexicalField this 'f_logUtil) l_msg l_obj l_method this)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            nil)) (t (signal (car jcaught) (cdr jcaught))))))))
  this)

    
(defun GraphicsException.jinit_3__2 (this l_msg l_className l_method)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "Exception" 1 this l_msg)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_guiLog) (GuiLog.jm_getInstance_0)) nil)
        (condition-case jcaught (progn
            (jm_showDialog_1 (JR.lexicalField this 'f_guiLog) l_msg)
            (jm_put_4 (JR.lexicalField this 'f_logUtil) l_msg l_className l_method this)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            nil)) (t (signal (car jcaught) (cdr jcaught))))))))
  this)
(JR.inheritStatics "GraphicsException" "Exception")


(JR.classPackage "GraphicsException" "org.allbinary.graphics.j2me")

