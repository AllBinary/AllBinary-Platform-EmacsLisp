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
;;;; package org.allbinary.input.automation.robot

(defclass InputRobotFactory (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_hashtable :initform nil)
   (f_helpSetListenerInterface :initform nil)))

(defvar InputRobotFactory.jcell_inputRobotFactory :jnone)
(defun InputRobotFactory.jstatic_inputRobotFactory ()
  (when (eq InputRobotFactory.jcell_inputRobotFactory :jnone) (setq InputRobotFactory.jcell_inputRobotFactory nil) (setq InputRobotFactory.jcell_inputRobotFactory (InputRobotFactory.jnew_0)))
  InputRobotFactory.jcell_inputRobotFactory)
(defun InputRobotFactory.jset_inputRobotFactory (value) (setq InputRobotFactory.jcell_inputRobotFactory value))
(gv-define-simple-setter InputRobotFactory.jstatic_inputRobotFactory InputRobotFactory.jset_inputRobotFactory)

    
(defun InputRobotFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (InputRobotFactory.jstatic_inputRobotFactory)))))

    
(defun InputRobotFactory.jnew_0 ()
  (let ((this (make-instance 'InputRobotFactory)))
    (InputRobotFactory.jinit_0 this)
    this))

(defun InputRobotFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_hashtable) (jm_createHashtable_0 (StdUtil.jm_getInstance_0)))
    
  (let (l_graphenv l_screens l_inputRobotInterface l_i)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_graphenv (GraphicsEnvironment.jm_getLocalGraphicsEnvironment_0))
            (setf l_screens (jm_getScreenDevices_0 l_graphenv))
            (setf l_inputRobotInterface nil)
            (progn
                (setf l_i 0)
                (cl-block jbreak (while (< l_i (length l_screens))
                    (cl-block jcontinue
                (setf l_inputRobotInterface (InputRobot.jnew_1 (aref l_screens l_i)))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Adding Robot: " (jm_getName_0 l_inputRobotInterface)) this "getRobots")
                (jm_put_2 (jm_get_0 this) (jm_getName_0 l_inputRobotInterface) l_inputRobotInterface))
                    (setf l_i (JR.i32 (+ l_i 1))))))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Number Of Robots: " (JR.str (jm_size_0 (JR.lexicalField this 'f_hashtable)))) this "getRobots")) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR)))) (t (signal (car jcaught) (cdr jcaught))))))))
  this)

    
(unless (fboundp 'jm_addListener_1) (cl-defgeneric jm_addListener_1 (this p1)))
(cl-defmethod jm_addListener_1 ((this InputRobotFactory) l_helpSetListenerInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_helpSetListenerInterface) l_helpSetListenerInterface))))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this InputRobotFactory) l_inputRobotInterface)
  (let (l_helpSet l_helpSetEvent)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Adding InputRobotInterface: " (jm_getName_0 l_inputRobotInterface)) this "add")
        (jm_put_2 (jm_get_0 this) (jm_getName_0 l_inputRobotInterface) l_inputRobotInterface)
        (setf l_helpSet (jm_getHelpSet_0 l_inputRobotInterface))
        (if (not (null (JR.lexicalField this 'f_helpSetListenerInterface)))
            (progn
            (if (not (null l_helpSet))
                (progn
                (if (not (JavaHelpSetNotifier.jm_isNotified_1 l_helpSet))
                    (progn
                    (setf l_helpSetEvent (HelpSetEvent.jnew_3 this l_helpSet (HelpSetEvent.jstatic_HELPSET_ADDED)))
                    (jm_helpSetAdded_1 (JR.lexicalField this 'f_helpSetListenerInterface) l_helpSetEvent))))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Null HelpSet For: " (jm_getName_0 l_inputRobotInterface)) this "add"))))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "No HelpSet Listener" this "add"))))))

    
(unless (fboundp 'jm_loadLibraries_0) (cl-defgeneric jm_loadLibraries_0 (this)))
(cl-defmethod jm_loadLibraries_0 ((this InputRobotFactory))
  (let (l_set l_nameArray l_size l_inputRobotInterface l_index)
    (cl-block jreturn
        (setf l_set (jm_keySet_0 (jm_get_0 this)))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Loading Libraries" this "loadLibraries")
        (setf l_nameArray (jm_toArray_0 l_set))
        (setf l_size (length l_nameArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_inputRobotInterface (jm_get_1 (InputRobotFactory.jm_getInstance_0) (aref l_nameArray l_index)))
            (InputRobotFactory.jm_loadLibrary_1 l_inputRobotInterface))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(defun InputRobotFactory.jm_loadLibraries_1 (l_collection)
  (let (l_logUtil l_iterator)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (jm_putF_3 l_logUtil "Loading Libraries" "InputRobotFactory" "loadLibraries")
        (setf l_iterator (jm_iterator_0 l_collection))
        (cl-block jbreak (while (jm_hasNext_0 l_iterator)
                (cl-block jcontinue
            (InputRobotFactory.jm_loadLibrary_1 (jm_next_0 l_iterator))))))))

    
(defun InputRobotFactory.jm_loadLibrary_1 (l_inputRobotInterface)
  (let (l_logUtil l_securedNativeLibraryInterface)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (if (InterfaceUtil.jm_isImplemented_2 "SecuredNativeLibraryInterface" l_inputRobotInterface)
            (progn
            (jm_putF_3 l_logUtil (JR.concat "Loading Library: " (jm_getName_0 l_inputRobotInterface)) "InputRobotFactory" "loadLibraries")
            (setf l_securedNativeLibraryInterface l_inputRobotInterface)
            (jm_load_0 l_securedNativeLibraryInterface))))))

    
(unless (fboundp 'jm_unloadLibraries_0) (cl-defgeneric jm_unloadLibraries_0 (this)))
(cl-defmethod jm_unloadLibraries_0 ((this InputRobotFactory))
  (let (l_set l_inputRobotInterface l_inputRobotArray l_size l_securedNativeLibraryInterface l_index)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Unloading Libraries" this "unloadLibraries")
        (setf l_set (jm_keySet_0 (jm_get_0 this)))
        (setf l_inputRobotInterface nil)
        (setf l_inputRobotArray (jm_toArray_0 l_set))
        (setf l_size (length l_inputRobotArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_inputRobotInterface (jm_get_1 this (aref l_inputRobotArray l_index)))
            (if (InterfaceUtil.jm_isImplemented_2 "SecuredNativeLibraryInterface" l_inputRobotInterface)
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Unloading Library: " (jm_getName_0 l_inputRobotInterface)) this "unloadLibraries")
                (setf l_securedNativeLibraryInterface l_inputRobotInterface)
                (jm_unload_0 l_securedNativeLibraryInterface))))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_get_0) (cl-defgeneric jm_get_0 (this)))
(cl-defmethod jm_get_0 ((this InputRobotFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_hashtable)))))

    
(unless (fboundp 'jm_get_1) (cl-defgeneric jm_get_1 (this p1)))
(cl-defmethod jm_get_1 ((this InputRobotFactory) l_name)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Getting Robot: " l_name) this "getRobots")
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_hashtable) l_name)))))


(JR.classPackage "InputRobotFactory" "org.allbinary.input.automation.robot")

