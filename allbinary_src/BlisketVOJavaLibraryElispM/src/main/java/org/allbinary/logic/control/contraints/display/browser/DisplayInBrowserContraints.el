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
;;;; package org.allbinary.logic.control.contraints.display.browser

(defclass DisplayInBrowserContraints (JObject)
  ((f_frameable :initform nil)
   (f_mountable :initform nil)
   (f_quickFrameable :initform nil)
   (f_mountedLink :initform nil)))

(JR.registerInterfaces (quote DisplayInBrowserContraints) (quote (DisplayInBrowserContraintsInterface )))

    
(defun DisplayInBrowserContraints.jnew_1 (l_node)
  (let ((this (make-instance 'DisplayInBrowserContraints)))
    (DisplayInBrowserContraints.jinit_1 this l_node)
    this))

(defun DisplayInBrowserContraints.jinit_1 (this l_node)
    
    
    
    
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_isMountable_0) (cl-defgeneric jm_isMountable_0 (this)))
(cl-defmethod jm_isMountable_0 ((this DisplayInBrowserContraints))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_mountable)))))

    
(unless (fboundp 'jm_setMountable_1) (cl-defgeneric jm_setMountable_1 (this p1)))
(cl-defmethod jm_setMountable_1 ((this DisplayInBrowserContraints) l_mountable)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_mountable) l_mountable))))

    
(unless (fboundp 'jm_isFrameable_0) (cl-defgeneric jm_isFrameable_0 (this)))
(cl-defmethod jm_isFrameable_0 ((this DisplayInBrowserContraints))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_frameable)))))

    
(unless (fboundp 'jm_setFrameable_1) (cl-defgeneric jm_setFrameable_1 (this p1)))
(cl-defmethod jm_setFrameable_1 ((this DisplayInBrowserContraints) l_frameable)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_frameable) l_frameable))))

    
(unless (fboundp 'jm_isQuickFrameable_0) (cl-defgeneric jm_isQuickFrameable_0 (this)))
(cl-defmethod jm_isQuickFrameable_0 ((this DisplayInBrowserContraints))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_quickFrameable)))))

    
(unless (fboundp 'jm_setQuickFrameable_1) (cl-defgeneric jm_setQuickFrameable_1 (this p1)))
(cl-defmethod jm_setQuickFrameable_1 ((this DisplayInBrowserContraints) l_quickFrameable)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_quickFrameable) l_quickFrameable))))

    
(unless (fboundp 'jm_getMountedLink_0) (cl-defgeneric jm_getMountedLink_0 (this)))
(cl-defmethod jm_getMountedLink_0 ((this DisplayInBrowserContraints))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_mountedLink)))))

    
(unless (fboundp 'jm_setMountedLink_1) (cl-defgeneric jm_setMountedLink_1 (this p1)))
(cl-defmethod jm_setMountedLink_1 ((this DisplayInBrowserContraints) l_mountedLink)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_mountedLink) l_mountedLink))))
(JR.inheritStatics "DisplayInBrowserContraints" "DisplayInBrowserContraintsInterface")


(JR.classPackage "DisplayInBrowserContraints" "org.allbinary.logic.control.contraints.display.browser")

