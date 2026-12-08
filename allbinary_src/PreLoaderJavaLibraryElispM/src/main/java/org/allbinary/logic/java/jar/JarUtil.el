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
;;;; package org.allbinary.logic.java.jar

(defclass JarUtil (JObject)
  ((f_jarURL :initform nil)))

    
(defun JarUtil.jnew_1 (l_jarURL)
  (let ((this (make-instance 'JarUtil)))
    (JarUtil.jinit_1 this l_jarURL)
    this))

(defun JarUtil.jinit_1 (this l_jarURL)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_jarURL) l_jarURL)))
  this)

    
(unless (fboundp 'jm_show_0) (cl-defgeneric jm_show_0 (this)))
(cl-defmethod jm_show_0 ((this JarUtil))
  (let (l_cache l_conn l_jis l_entry l_offset l_i l_newcache l_tmp)
    (cl-block jreturn
        (setf l_cache (JR.tagArray "B" (JR.newArray 0 1024)))
        (condition-case jcaught (progn
            (setf l_conn (jm_openConnection_0 (JR.lexicalField this 'f_jarURL)))
            (setf l_jis (JarInputStream.jnew_1 (jm_getInputStream_0 l_conn)))
            (cl-block jbreak (while t
                    (cl-block jcontinue
                (setf l_entry (jm_getNextJarEntry_0 l_jis))
                (if (not (null l_entry))
                    (progn
                    (if (not (jm_isDirectory_0 l_entry))
                        (progn
                        (setf l_offset 0)
                        (setf l_i 0)
                        (cl-block jbreak (while (not (eq (setf l_i (jm_read_3 l_jis l_cache l_offset (JR.i32 (- (length l_cache) l_offset)))) (JR.i32 (- 1))))
                                (cl-block jcontinue
                            (setf l_offset (JR.i32 (+ l_offset l_i)))
                            (if (>= l_offset (length l_cache))
                                (progn
                                (setf l_newcache (JR.tagArray "B" (JR.newArray 0 (JR.i32 (+ (length l_cache) 1024)))))
                                (JR.arraycopy l_cache 0 l_newcache 0 (length l_cache))
                                (setf l_cache l_newcache))))))
                        (setf l_tmp (JR.tagArray "B" (JR.newArray 0 l_offset)))
                        (JR.arraycopy l_cache 0 l_tmp 0 l_offset)
                        (JR.println (jm_getName_0 l_entry)))))
                    (progn
                    (cl-return-from jbreak))))))) (error (cond
 ((JR.catchMatches jcaught (quote (IOException ))) (let ((l_ex (JR.caught jcaught)))
            (JR.println (JR.str l_ex))
            (jm_printStackTrace_0 l_ex))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun JarUtil.jm_main_1 (l_args)
  (let ()
    (cl-block jreturn
        (jm_show_0 (JarUtil.jnew_1 (URL.jnew_1 "file:///G:/mnt/bc/mydev/working/j2me/MiniSpaceWars/MiniSpaceWars/dist/MiniSpaceWars.jar"))))))


(JR.classPackage "JarUtil" "org.allbinary.logic.java.jar")

