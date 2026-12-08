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
;;;; package org.allbinary.logic.java.anyType

(defclass InterfaceUtil (JObject)
  ())

    
(defun InterfaceUtil.jnew_0 ()
  (let ((this (make-instance 'InterfaceUtil)))
    (InterfaceUtil.jinit_0 this)
    this))

(defun InterfaceUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun InterfaceUtil.jm_viewAll_2 (l_myClass l_lineBreak)
  (let (l_stringBuffer l_interfaces l_index)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_interfaces (jm_getInterfaces_0 l_myClass))
        (jm_append_1 l_stringBuffer l_lineBreak)
        (jm_append_1 l_stringBuffer "Interfaces: ")
        (jm_append_1 l_stringBuffer l_lineBreak)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length l_interfaces))
                (cl-block jcontinue
            (jm_append_1 l_stringBuffer "Interface: ")
            (jm_append_1 l_stringBuffer (jm_getName_0 (aref l_interfaces l_index)))
            (jm_append_1 l_stringBuffer l_lineBreak))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(defun InterfaceUtil.jm_getClass_2 (l_interfaceName l_interfaces)
  (let (l_index)
    (cl-block jreturn
        (if (and (and (not (null l_interfaceName)) (not (null l_interfaces))) (> (length l_interfaces) 0))
            (progn
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (length l_interfaces))
                    (cl-block jcontinue
                (if (>= (jm_indexOf_1 (jm_getName_0 (aref l_interfaces l_index)) l_interfaceName) 0)
                    (progn
                    (cl-return-from jreturn (aref l_interfaces l_index)))))
                    (setf l_index (JR.i32 (+ l_index 1))))))))
        (cl-return-from jreturn nil))))

    
(defun InterfaceUtil.jm_isImplemented_2__1 (l_clazz l_anyType)
  (let (l_classes l_index)
    (cl-block jreturn
        (setf l_classes (jm_getInterfaces_0 (JR.className l_anyType)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length l_classes))
                (cl-block jcontinue
            (if (= (jm_compareTo_1 (jm_getName_0 l_clazz) (jm_getName_0 (aref l_classes l_index))) 0)
                (progn
                (cl-return-from jreturn t))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn nil))))

    
(defun InterfaceUtil.jm_isImplemented_2__2 (l_className l_anyType)
  (let (l_classes l_index)
    (cl-block jreturn
        (setf l_classes (jm_getInterfaces_0 (JR.className l_anyType)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length l_classes))
                (cl-block jcontinue
            (if (= (jm_indexOf_1 (jm_getName_0 (aref l_classes l_index)) l_className) 0)
                (progn
                (cl-return-from jreturn t))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn nil))))

(defun InterfaceUtil.jm_isImplemented_2 (l_className l_anyType)
  (JR.overload (list
    (list (function InterfaceUtil.jm_isImplemented_2__1) (list "L:Class" "L:Any"))
    (list (function InterfaceUtil.jm_isImplemented_2__2) (list "S" "L:Any"))) l_className l_anyType))

    
(defun InterfaceUtil.jm_isImplementedView_2 (l_clazz l_anyType)
  (let (l_stringBuffer l_classes l_index)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_classes (jm_getInterfaces_0 (JR.className l_anyType)))
        (jm_append_1 l_stringBuffer (JR.unescape "isImplementedView: \\n"))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length l_classes))
                (cl-block jcontinue
            (jm_append_1 l_stringBuffer (jm_getName_0 l_clazz))
            (jm_append_1 l_stringBuffer " should be = ")
            (jm_append_1 l_stringBuffer (jm_getName_0 (aref l_classes l_index)))
            (jm_append_1 l_stringBuffer (jm_getName_0 (aref l_classes l_index)))
            (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_NEW_LINE)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))


(JR.classPackage "InterfaceUtil" "org.allbinary.logic.java.anyType")

